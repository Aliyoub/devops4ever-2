#!/bin/bash
# Prépare l'incident : version 2 saine, puis version 3 dont le démarrage (60 s) dépasse ce que tolère la liveness.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
kubectl create namespace boutique
kubectl config set-context --current --namespace=boutique
cat > /root/catalogue-v2.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue
  namespace: boutique
spec:
  replicas: 2
  selector:
    matchLabels:
      app: catalogue
  template:
    metadata:
      labels:
        app: catalogue
      annotations:
        version: "2"
    spec:
      containers:
      - name: catalogue
        image: nginx:1.27-alpine
        ports:
        - containerPort: 80
        livenessProbe:
          httpGet:
            path: /
            port: 80
          initialDelaySeconds: 10
YAML
cat > /root/catalogue-v3.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue
  namespace: boutique
spec:
  replicas: 2
  selector:
    matchLabels:
      app: catalogue
  template:
    metadata:
      labels:
        app: catalogue
      annotations:
        version: "3"
    spec:
      containers:
      - name: catalogue
        image: nginx:1.27-alpine
        # La version 3 charge un cache pendant 60 secondes avant de servir.
        command: ["sh", "-c", "echo 'Chargement du cache…'; sleep 60; exec nginx -g 'daemon off;'"]
        ports:
        - containerPort: 80
        livenessProbe:
          httpGet:
            path: /
            port: 80
          initialDelaySeconds: 10
YAML
kubectl apply -f /root/catalogue-v2.yaml
kubectl rollout status deployment/catalogue -n boutique --timeout=300s
kubectl apply -f /root/catalogue-v3.yaml
# attendre au moins un redémarrage par la liveness
for i in $(seq 1 90); do
  kubectl get events -n boutique --field-selector reason=Killing -o name 2>/dev/null | grep -q . && break
  sleep 2
done
rm -f /root/catalogue-v2.yaml
touch /tmp/setup-termine
