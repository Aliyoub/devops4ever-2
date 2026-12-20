#!/bin/bash
# Prépare l'incident : quota plein (4 × 2Gi de limite mémoire = 8Gi), puis mise à jour avec maxSurge 1 / maxUnavailable 0.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
kubectl create namespace catalogue
kubectl config set-context --current --namespace=catalogue
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata:
  name: quota-catalogue
  namespace: catalogue
spec:
  hard:
    limits.memory: 8Gi
YAML
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue
  namespace: catalogue
spec:
  replicas: 4
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 0
  selector:
    matchLabels:
      app: catalogue
  template:
    metadata:
      labels:
        app: catalogue
    spec:
      containers:
      - name: catalogue
        image: nginx:1.27-alpine
        resources:
          requests:
            memory: 32Mi
          limits:
            memory: 2Gi
YAML
kubectl rollout status deployment/catalogue -n catalogue --timeout=300s
kubectl set image deployment/catalogue catalogue=nginx:1.28-alpine -n catalogue
# attendre que le refus du quota apparaisse dans les conditions du Deployment
for i in $(seq 1 60); do
  kubectl get deploy catalogue -n catalogue -o jsonpath='{.status.conditions[?(@.type=="ReplicaFailure")].reason}' | grep -q FailedCreate && break
  sleep 2
done
touch /tmp/setup-termine
