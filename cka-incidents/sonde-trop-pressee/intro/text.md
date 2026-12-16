# La sonde trop pressée

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cka/la-sonde-trop-pressee). Cas fictif, à reproduire dans un cluster jetable.*

La version 3 du `catalogue` vient d'être mise en production dans le namespace `boutique`. Nouveauté : au démarrage, elle charge un cache, ce qui prend environ **60 secondes**. Depuis, ses Pods redémarrent en boucle.

Le manifeste de la version 3 est dans `/root/catalogue-v3.yaml`.

Votre mission :

1. trouver qui arrête le conteneur, et pourquoi ;
2. rétablir le service au plus vite ;
3. redéployer la version 3 avec des sondes adaptées à son démarrage lent.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer. La préparation prend environ deux minutes.
