# Incident résolu

Vous avez :

- suivi l'ordre de la démarche officielle : Service défini, EndpointSlices, labels des Pods ;
- trouvé la cause : le sélecteur `app=suivi-colis` ne correspondait à aucun Pod ;
- corrigé le Service sans toucher au Deployment ;
- prouvé que le Service répond par son nom depuis le cluster.

**À retenir**

- Des Pods `Running` et `Ready` ne suffisent pas : un Service n'envoie le trafic qu'aux Pods que son sélecteur choisit.
- `kubectl get endpointslices -l kubernetes.io/service-name=<service>` montre directement si le Service a des Pods derrière lui.
- Un sélecteur par égalité exige que toutes ses conditions soient satisfaites ; `app` et `application` sont deux clés différentes.
- Le sélecteur d'un Deployment ne peut plus être modifié après sa création.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cka/le-service-qui-ne-menait-nulle-part).
