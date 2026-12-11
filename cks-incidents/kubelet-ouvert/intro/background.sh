#!/bin/bash
# Prépare l'incident : sur node01, un « vieux script » ajoute au kubelet des paramètres de ligne
# de commande permissifs, qui l'emportent sur le fichier de configuration. Et la supervision a
# reçu « get » sur nodes/proxy.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get node node01 -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}')" = "True" ]; do sleep 2; done

ssh -o StrictHostKeyChecking=no node01 'bash -s' <<'NODE'
set -x
F=/etc/default/kubelet
OLD=""
[ -f $F ] && OLD=$(sed -n 's/^KUBELET_EXTRA_ARGS=//p' $F | tr -d '"')
cp -a $F /root/.kubelet-default.orig 2>/dev/null || true
echo "KUBELET_EXTRA_ARGS=\"$OLD --anonymous-auth=true --authorization-mode=AlwaysAllow --read-only-port=10255\"" > $F
# Sécurité : si l'unité systemd ne lit pas /etc/default/kubelet, on l'y branche
# (le drop-in kubeadm passe déjà $KUBELET_EXTRA_ARGS au kubelet)
if ! systemctl cat kubelet | grep -q 'EnvironmentFile=-\?/etc/default/kubelet'; then
  mkdir -p /etc/systemd/system/kubelet.service.d
  printf '[Service]\nEnvironmentFile=-/etc/default/kubelet\n' > /etc/systemd/system/kubelet.service.d/20-default-kubelet.conf
  systemctl daemon-reload
fi
systemctl restart kubelet
NODE

# Une application sur node01, pour vérifier plus tard que kubectl logs fonctionne toujours
kubectl create namespace calcul
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: moteur-calcul
  namespace: calcul
spec:
  nodeName: node01
  containers:
  - name: moteur
    image: busybox:1.36
    command: ["sh", "-c", "while true; do echo calcul en cours; sleep 5; done"]
---
apiVersion: v1
kind: Namespace
metadata:
  name: supervision
---
apiVersion: v1
kind: ServiceAccount
metadata:
  name: collecteur
  namespace: supervision
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: supervision-noeuds
rules:
- apiGroups: [""]
  resources: ["nodes", "nodes/proxy"]
  verbs: ["get", "list"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: supervision-noeuds
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: supervision-noeuds
subjects:
- kind: ServiceAccount
  name: collecteur
  namespace: supervision
YAML

# Attendre que le kubelet de node01 réponde de façon anonyme
for i in $(seq 1 60); do
  [ "$(curl -sk -o /dev/null -w '%{http_code}' https://node01:10250/pods)" = "200" ] && break
  sleep 2
done
kubectl wait --for=condition=Ready pod/moteur-calcul -n calcul --timeout=180s
touch /tmp/setup-termine
