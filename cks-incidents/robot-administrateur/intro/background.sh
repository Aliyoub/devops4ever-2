#!/bin/bash
# Prépare l'incident : un robot d'onboarding avec un rôle « simplifié » (jokers sur le groupe RBAC),
# un jeton de longue durée, et le ClusterRoleBinding qu'il s'est lui-même accordé.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done

kubectl create namespace onboarding
kubectl create namespace paiement
kubectl create namespace equipe-nouvelle
kubectl create serviceaccount robot-equipes -n onboarding

kubectl apply -f - <<'YAML'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: robot-equipes
  annotations:
    commentaire: "pour simplifier"
rules:
- apiGroups: ["rbac.authorization.k8s.io"]
  resources: ["*"]
  verbs: ["*"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: robot-equipes
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: robot-equipes
subjects:
- kind: ServiceAccount
  name: robot-equipes
  namespace: onboarding
---
apiVersion: v1
kind: Secret
metadata:
  name: robot-equipes-token
  namespace: onboarding
  annotations:
    kubernetes.io/service-account.name: robot-equipes
type: kubernetes.io/service-account-token
---
apiVersion: v1
kind: Secret
metadata:
  name: base-paiement
  namespace: paiement
stringData:
  mot-de-passe: ne-jamais-faire-ca-en-vrai
YAML

# L'« attaque » : le robot se lie lui-même à cluster-admin. Cela réussit uniquement parce que
# son rôle lui donne le verbe bind (via le joker).
until kubectl get secret robot-equipes-token -n onboarding -o jsonpath='{.data.token}' | grep -q .; do sleep 1; done
# (le cache RBAC peut mettre quelques secondes à prendre en compte le binding du robot)
for i in $(seq 1 30); do
  kubectl create clusterrolebinding support-temporaire --clusterrole=cluster-admin \
    --serviceaccount=onboarding:robot-equipes \
    --as=system:serviceaccount:onboarding:robot-equipes && break
  sleep 2
done

touch /tmp/setup-termine
