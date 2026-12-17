# Incident résolu

Vous avez :

- confirmé le refus avec l'identité exacte du robot, grâce à `kubectl auth can-i --as` ;
- trouvé l'erreur : le RoleBinding de `tarifs` désignait `tarifs/deployeur` au lieu de `outils/deployeur` ;
- corrigé le sujet sans changer de rôle ni accorder de droits supplémentaires ;
- prouvé que le robot peut de nouveau déployer dans `tarifs`.

**À retenir**

- `Forbidden` (HTTP 403) : authentifié, mais refusé par l'autorisation.
- Les permissions RBAC s'additionnent : un refus signifie qu'aucune règle n'accorde le droit.
- `kubectl auth can-i … --as system:serviceaccount:<namespace>:<nom>` interroge directement la couche d'autorisation.
- Un RoleBinding peut référencer un ClusterRole : les droits ne valent alors que dans son namespace.
- Les sujets d'un binding peuvent être modifiés ; son `roleRef` est immuable.
- `cluster-admin` n'est jamais la correction d'un sujet mal écrit.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cka/le-robot-qui-n-avait-pas-le-droit).
