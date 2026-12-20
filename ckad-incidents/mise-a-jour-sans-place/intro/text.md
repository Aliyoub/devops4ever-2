# La mise à jour qui attendait une place

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/ckad/la-mise-a-jour-qui-attendait-une-place). Cas fictif, à reproduire dans un cluster jetable.*

Le service `catalogue` tourne avec **4 réplicas** dans le namespace `catalogue`. Pour éviter toute coupure, sa stratégie de mise à jour est réglée sur `maxUnavailable: 0` et `maxSurge: 1`.

Un correctif urgent vient d'être lancé (image `nginx:1.28-alpine`). Depuis, `kubectl rollout status` n'avance plus et les anciens Pods tournent toujours.

Votre mission :

1. trouver ce qui empêche la création des nouveaux Pods ;
2. débloquer la mise à jour en gardant zéro coupure ;
3. préparer les prochaines mises à jour pour qu'elles passent sans place supplémentaire.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer. La préparation prend environ deux minutes.
