#!/bin/bash
# Prépare l'incident : CronJob (Forbid) dont le Pod contient un expéditeur de journaux déclaré dans containers, qui ne s'arrête jamais.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
until [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")" -ge 2 ]; do sleep 2; done
kubectl create namespace compta
kubectl config set-context --current --namespace=compta
kubectl apply -f - <<'YAML'
apiVersion: batch/v1
kind: CronJob
metadata:
  name: export-comptable
  namespace: compta
spec:
  schedule: "*/2 * * * *"
  concurrencyPolicy: Forbid
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: Never
          volumes:
          - name: journaux
            emptyDir: {}
          containers:
          - name: export
            image: busybox:1.36
            command: ["sh", "-c", "echo 'Export comptable : début' >> /var/log/export/export.log; sleep 10; echo 'Export comptable : terminé' >> /var/log/export/export.log"]
            volumeMounts:
            - name: journaux
              mountPath: /var/log/export
          - name: expediteur-journaux
            image: busybox:1.36
            command: ["sh", "-c", "trap 'exit 0' TERM; touch /var/log/export/export.log; tail -F /var/log/export/export.log & wait"]
            volumeMounts:
            - name: journaux
              mountPath: /var/log/export
YAML
# attendre que le premier export soit terminé alors que le Job reste actif
for i in $(seq 1 120); do
  kubectl get pods -n compta -o jsonpath='{.items[*].status.containerStatuses[?(@.name=="export")].state.terminated.reason}' 2>/dev/null | grep -q Completed && break
  sleep 3
done
touch /tmp/setup-termine
