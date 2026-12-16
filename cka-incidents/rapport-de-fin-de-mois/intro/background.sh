#!/bin/bash
# Prépare l'incident : un conteneur qui alloue 300 Mo avec une limite de 256Mi (outil stress, comme dans la documentation officielle).
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
kubectl create namespace compta
kubectl apply -n compta -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: facturation
spec:
  replicas: 1
  selector:
    matchLabels:
      app: facturation
  template:
    metadata:
      labels:
        app: facturation
    spec:
      containers:
      - name: facturation
        image: polinux/stress
        command: ["stress"]
        args: ["--vm", "1", "--vm-bytes", "300M", "--vm-hang", "1"]
        resources:
          requests:
            memory: "128Mi"
          limits:
            memory: "256Mi"
YAML
kubectl config set-context --current --namespace=compta
# attendre le premier arrêt OOMKilled
for i in $(seq 1 150); do
  kubectl get pods -n compta -l app=facturation -o jsonpath='{.items[0].status.containerStatuses[0].lastState.terminated.reason}' 2>/dev/null | grep -q OOMKilled && break
  sleep 2
done
touch /tmp/setup-termine
