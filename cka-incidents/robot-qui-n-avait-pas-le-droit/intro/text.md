# Le robot qui n'avait pas le droit

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cka/le-robot-qui-n-avait-pas-le-droit). Cas fictif, à reproduire dans un cluster jetable.*

La chaîne de déploiement utilise le compte de service `deployeur` du namespace `outils`. Elle déploie sans problème dans `recette`. Mais dans le nouveau namespace `tarifs`, créé ce matin à partir du modèle habituel, elle reçoit :

```
Error from server (Forbidden): deployments.apps is forbidden: User "system:serviceaccount:outils:deployeur" cannot create resource "deployments" in API group "apps" in the namespace "tarifs"
```

Un collègue propose de « donner `cluster-admin` au robot, pour être tranquille ». Ce n'est pas la bonne réponse.

Votre mission :

1. confirmer le refus avec l'identité exacte du robot ;
2. trouver l'erreur dans le RoleBinding de `tarifs` ;
3. la corriger, sans accorder de droits supplémentaires.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer.
