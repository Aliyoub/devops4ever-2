#!/bin/bash
# Prépare l'incident : des Pods étiquetés application=suivi-colis, un Service qui sélectionne app=suivi-colis.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
kubectl create namespace livraison
kubectl apply -n livraison -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: suivi-colis
spec:
  replicas: 3
  selector:
    matchLabels:
      application: suivi-colis
  template:
    metadata:
      labels:
        application: suivi-colis
    spec:
      containers:
      - name: web
        image: nginx:1.27-alpine
        ports:
        - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: suivi-colis
spec:
  selector:
    app: suivi-colis
  ports:
  - port: 80
    targetPort: 80
YAML
kubectl config set-context --current --namespace=livraison
kubectl rollout status deployment/suivi-colis -n livraison --timeout=300s
touch /tmp/setup-termine
