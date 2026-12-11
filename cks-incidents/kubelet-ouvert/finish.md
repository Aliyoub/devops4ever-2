# Incident résolu

Vous avez :

- constaté qu'un kubelet acceptait des requêtes anonymes, avec tous les droits ;
- trouvé la cause : des paramètres de ligne de commande permissifs, qui l'emportaient sur un fichier de configuration sûr ;
- refermé l'accès anonyme et le port en lecture seule, sans casser `kubectl logs` ;
- remplacé un droit `nodes/proxy` dangereux par `nodes/metrics` et `nodes/stats`.

**À retenir**

- En ligne de commande, `--anonymous-auth` vaut `true` et `--authorization-mode` vaut `AlwaysAllow` par défaut ; dans un fichier `KubeletConfiguration`, l'accès anonyme est désactivé et le mode est `Webhook`.
- Un paramètre de ligne de commande l'emporte sur la même valeur du fichier : vérifiez toujours comment le kubelet est réellement lancé.
- `get` sur `nodes/proxy` permet d'exécuter des commandes dans les conteneurs du nœud : c'est un droit d'administration.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cks/le-kubelet-qui-repondait-a-tout-le-monde).
