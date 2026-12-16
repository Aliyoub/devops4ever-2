# Incident résolu

Vous avez :

- trouvé le coupable : la sonde de liveness tuait le conteneur avant la fin de son démarrage ;
- rétabli le service avec `kubectl rollout undo` ;
- redéployé la version 3 avec une sonde de démarrage et une sonde de readiness.

**À retenir**

- Quand la liveness échoue `failureThreshold` fois de suite, le kubelet tue le conteneur, qui est redémarré selon la politique du Pod.
- Valeurs par défaut : `periodSeconds` 10 s, `timeoutSeconds` 1 s, `failureThreshold` 3, `initialDelaySeconds` 0 s.
- Tant que la `startupProbe` n'a pas réussi, ni la liveness ni la readiness ne s'exécutent. Réglez `failureThreshold × periodSeconds` sur le pire temps de démarrage.
- Une readiness qui échoue ne redémarre pas le conteneur : l'adresse du Pod est retirée des EndpointSlices des Services.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cka/la-sonde-trop-pressee).
