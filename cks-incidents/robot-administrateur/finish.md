# Incident résolu

Vous avez :

- trouvé l'origine de l'escalade : un joker sur le groupe `rbac.authorization.k8s.io`, qui donnait les verbes `bind` et `escalate` ;
- contenu l'incident : binding supprimé, jeton de longue durée révoqué ;
- réduit le robot au strict nécessaire : `create` sur `rolebindings`, `bind` limité à `edit` et `view` ;
- vérifié le résultat avec `kubectl auth can-i --as`.

**À retenir**

- On ne peut créer un lien vers un rôle que si l'on possède toutes ses permissions, ou si l'on a le verbe `bind` sur ce rôle ; même logique pour créer un rôle, avec le verbe `escalate`.
- `bind`, `escalate` et `impersonate` sont des droits d'administration.
- Pas d'étoile dans les règles RBAC, surtout sur le groupe `rbac.authorization.k8s.io`.
- Pour l'automatisation, préférez des jetons de courte durée : `kubectl create token`.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cks/le-robot-qui-s-etait-nomme-administrateur).
