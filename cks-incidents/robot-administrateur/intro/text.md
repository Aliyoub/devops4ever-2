# Le robot qui s'était nommé administrateur

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cks/le-robot-qui-s-etait-nomme-administrateur). Cas fictif, à reproduire dans un cluster jetable.*

Lundi, 9 h. Le journal d'audit signale que dimanche, à 3 h du matin, un **ClusterRoleBinding** a donné le rôle `cluster-admin` au ServiceAccount `robot-equipes` du namespace `onboarding`. Ce robot prépare les namespaces des nouvelles équipes : il n'a jamais été prévu qu'il soit administrateur.

Votre mission :

1. comprendre comment le robot a pu s'accorder ce rôle ;
2. contenir l'incident ;
3. limiter le robot à ce dont il a réellement besoin : **donner les rôles `edit` ou `view` aux équipes, dans leur namespace** ;
4. prouver que la correction fonctionne.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer.
