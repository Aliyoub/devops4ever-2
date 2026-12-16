# Incident résolu

Vous avez :

- lu la vraie raison des redémarrages : `OOMKilled`, code de sortie `137` ;
- lu les journaux de l'instance qui a planté avec `kubectl logs --previous` ;
- fixé une request et une limite mémoire adaptées au besoin réel.

**À retenir**

- `CrashLoopBackOff` est un symptôme : le kubelet espace les redémarrages d'un conteneur qui plante en boucle (10 s, 20 s, 40 s…, plafonné par défaut à 5 minutes).
- `OOMKilled` : le conteneur a dépassé sa limite mémoire.
- Le scheduler place les Pods d'après leurs requests, pas d'après leur consommation réelle.
- Sans limite mémoire, un conteneur peut utiliser toute la mémoire disponible de son nœud.
- En production, mesurez le pic réel (par exemple avec `kubectl top`, qui nécessite metrics-server) avant de fixer les valeurs.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cka/le-rapport-de-fin-de-mois).
