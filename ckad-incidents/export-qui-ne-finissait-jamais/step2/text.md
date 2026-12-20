Déclarez `expediteur-journaux` en **sidecar natif** dans le modèle de Pod du CronJob :

- déplacez-le de `containers` vers `initContainers` ;
- ajoutez-lui `restartPolicy: Always`.

Un tel conteneur démarre avant les conteneurs principaux, tourne pendant toute la vie du Pod, et n'empêche pas un Job de se terminer une fois le conteneur principal fini.

Ajoutez aussi un garde-fou au Job : `activeDeadlineSeconds: 300`.

```plain
kubectl edit cronjob export-comptable
```{{exec}}

<details><summary>Solution</summary>

Le plus simple est de réappliquer le CronJob complet :

```plain
cat <<'YAML' | kubectl apply -f -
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
      activeDeadlineSeconds: 300
      template:
        spec:
          restartPolicy: Never
          volumes:
          - name: journaux
            emptyDir: {}
          initContainers:
          - name: expediteur-journaux
            image: busybox:1.36
            restartPolicy: Always
            command: ["sh", "-c", "trap 'exit 0' TERM; touch /var/log/export/export.log; tail -F /var/log/export/export.log & wait"]
            volumeMounts:
            - name: journaux
              mountPath: /var/log/export
          containers:
          - name: export
            image: busybox:1.36
            command: ["sh", "-c", "echo 'Export comptable : début' >> /var/log/export/export.log; sleep 10; echo 'Export comptable : terminé' >> /var/log/export/export.log"]
            volumeMounts:
            - name: journaux
              mountPath: /var/log/export
YAML
```{{exec}}

Le Job bloqué n'est pas modifié : il a été créé avec l'ancien modèle.

</details>
