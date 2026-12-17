# Incident résolu

Vous avez :

- lu le message du scheduler : `FailedScheduling`, CPU insuffisant sur un nœud, taint non toléré sur l'autre ;
- constaté que les requests réservaient la capacité du nœud, bien au-delà de la consommation réelle ;
- laissé en place le taint du plan de contrôle ;
- fixé la request CPU d'après la mesure, et fait placer tous les réplicas.

**À retenir**

- `Pending` : le Pod n'a pu être placé sur aucun nœud ; `kubectl describe pod` montre les messages du scheduler.
- Le scheduler raisonne sur les requests : il refuse un placement même si l'utilisation réelle du nœud est très basse.
- `kubectl describe node` montre la capacité, la part allouable et les requests des Pods du nœud.
- Un taint `NoSchedule` empêche le placement des Pods qui ne le tolèrent pas ; une toleration autorise le placement sans l'imposer.
- En production, mesurez la consommation (par exemple avec `kubectl top`, qui nécessite metrics-server) avant de fixer les requests.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cka/les-pods-qui-attendaient-leur-tour).
