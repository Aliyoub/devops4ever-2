#!/bin/bash
# Prépare l'incident : une tâche planifiée ramène CoreDNS à zéro réplica toutes les 2 minutes.
# Elle appelle l'API par l'adresse IP de KUBERNETES_SERVICE_HOST : elle fonctionne même sans DNS.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
kubectl create namespace plateforme
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ServiceAccount
metadata:
  name: economies
  namespace: plateforme
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: economies
  namespace: kube-system
rules:
- apiGroups: ["apps"]
  resources: ["deployments/scale"]
  verbs: ["get", "patch", "update"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: economies
  namespace: kube-system
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: economies
subjects:
- kind: ServiceAccount
  name: economies
  namespace: plateforme
---
apiVersion: batch/v1
kind: CronJob
metadata:
  name: economies-composants
  namespace: plateforme
spec:
  schedule: "*/2 * * * *"
  successfulJobsHistoryLimit: 1
  failedJobsHistoryLimit: 1
  jobTemplate:
    spec:
      template:
        spec:
          serviceAccountName: economies
          restartPolicy: Never
          containers:
          - name: economies
            image: curlimages/curl:8.11.1
            command:
            - sh
            - -c
            - |
              SA=/var/run/secrets/kubernetes.io/serviceaccount
              curl -sS --cacert $SA/ca.crt -X PATCH \
                -H "Authorization: Bearer $(cat $SA/token)" \
                -H "Content-Type: application/merge-patch+json" \
                -d '{"spec":{"replicas":0}}' \
                "https://$KUBERNETES_SERVICE_HOST:$KUBERNETES_SERVICE_PORT/apis/apps/v1/namespaces/kube-system/deployments/coredns/scale"
YAML
kubectl scale deployment coredns -n kube-system --replicas=0
kubectl wait --for=delete pod -n kube-system -l k8s-app=kube-dns --timeout=120s
kubectl run dnsutils --image=busybox:1.36 --restart=Never -- sleep infinity
kubectl wait --for=condition=Ready pod/dnsutils --timeout=180s
touch /tmp/setup-termine
