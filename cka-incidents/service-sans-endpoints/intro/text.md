# Le service qui ne menait nulle part

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cka/le-service-qui-ne-menait-nulle-part). Cas fictif, à reproduire dans un cluster jetable.*

Le nouveau microservice `suivi-colis` vient d'être mis en production dans le namespace `livraison`. Ses 3 Pods sont `Running` et `Ready`, sans aucun redémarrage. Pourtant, les autres services n'obtiennent aucune réponse en appelant `http://suivi-colis`.

Votre mission :

1. trouver pourquoi le Service ne mène à aucun Pod ;
2. corriger le Service, **sans toucher au Deployment** ;
3. prouver que le Service répond depuis le cluster.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer.
