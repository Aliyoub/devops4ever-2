#!/bin/bash
# Prépare l'incident : des Pods qui demandent 1 CPU chacun, plus nombreux que ce que node01 peut réserver.
# Le nombre de réplicas est calculé d'après le CPU encore réservable sur node01, pour que 300m par Pod tienne.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
toM() { v=$1; case "$v" in *m) echo ${v%m};; "") echo 0;; *) echo $(( v * 1000 ));; esac; }
alloc=$(toM $(kubectl get node node01 -o jsonpath='{.status.allocatable.cpu}'))
used=0
for r in $(kubectl get pods -A --field-selector spec.nodeName=node01,status.phase!=Succeeded,status.phase!=Failed -o jsonpath='{range .items[*].spec.containers[*]}{.resources.requests.cpu}{" "}{end}'); do
  used=$(( used + $(toM $r) ))
done
libre=$(( alloc - used - 200 ))
rep=$(( libre / 300 )); [ $rep -gt 6 ] && rep=6; [ $rep -lt 2 ] && rep=2
# request initiale : au moins 1 CPU, et assez pour que tous les réplicas ne tiennent pas
req=$(( libre / (rep - 1) + 50 )); [ $req -lt 1000 ] && req=1000
echo "alloc=$alloc used=$used libre=$libre replicas=$rep request=${req}m" > /root/.preparation.log
kubectl create namespace ventes
kubectl config set-context --current --namespace=ventes
kubectl apply -n ventes -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata:
  name: commandes
spec:
  replicas: $rep
  selector:
    matchLabels:
      app: commandes
  template:
    metadata:
      labels:
        app: commandes
    spec:
      containers:
      - name: commandes
        image: nginx:1.27-alpine
        resources:
          requests:
            cpu: "${req}m"
YAML
for i in $(seq 1 60); do
  kubectl get pods -n ventes --field-selector=status.phase=Pending -o name | grep -q . && break
  sleep 2
done
sleep 5
touch /tmp/setup-termine
