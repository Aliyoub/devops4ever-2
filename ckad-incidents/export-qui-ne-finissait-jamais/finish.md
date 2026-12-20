# Incident résolu

Vous avez :

- trouvé le coupable : un expéditeur de journaux sans fin, déclaré comme conteneur ordinaire ;
- déclaré l'expéditeur en sidecar natif (`initContainers` avec `restartPolicy: Always`) et ajouté `activeDeadlineSeconds` ;
- supprimé le Job bloqué et lancé un export de rattrapage avec `kubectl create job --from=cronjob/…`.

**À retenir**

- Un Pod ne passe en phase `Succeeded` que lorsque tous ses conteneurs se sont terminés avec succès.
- Avec `concurrencyPolicy: Forbid`, si l'exécution précédente n'est pas terminée, le CronJob saute la nouvelle.
- Dans un Job, un sidecar natif n'empêche pas le Job de se terminer une fois le conteneur principal fini ; à l'arrêt du Pod, les sidecars sont arrêtés après les conteneurs principaux, dans l'ordre inverse de leur déclaration.
- Une fois `activeDeadlineSeconds` atteint, les Pods en marche du Job sont arrêtés et le Job passe en `Failed` avec la raison `DeadlineExceeded`.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/ckad/l-export-qui-ne-finissait-jamais).
