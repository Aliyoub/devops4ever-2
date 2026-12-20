# Incident résolu

Vous avez :

- trouvé le blocage : le quota plein refusait le Pod supplémentaire exigé par `maxSurge` ;
- débloqué la mise à jour en faisant la place d'un Pod, sans coupure ;
- rendu les prochaines mises à jour compatibles avec le quota plein (`maxSurge: 0`, `maxUnavailable: 1`).

**À retenir**

- Une création qui dépasserait un ResourceQuota est refusée avec une erreur 403 `Forbidden` qui explique la contrainte.
- La création d'un Deployment réussit même si ses Pods dépassent le quota : l'échec apparaît dans la condition `ReplicaFailure` (`FailedCreate`) et les événements du ReplicaSet.
- Remèdes documentés : réduire le Deployment, réduire d'autres charges du namespace, ou augmenter le quota.
- Avec un quota sur `cpu` ou `memory`, chaque nouveau Pod doit déclarer ses requests ou limits pour cette ressource ; un LimitRange peut imposer des valeurs par défaut.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/ckad/la-mise-a-jour-qui-attendait-une-place).
