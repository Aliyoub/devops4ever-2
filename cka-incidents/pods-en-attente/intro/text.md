# Les Pods qui attendaient leur tour

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cka/les-pods-qui-attendaient-leur-tour). Cas fictif, à reproduire dans un cluster jetable.*

Pour absorber les soldes, l'équipe a augmenté le nombre de réplicas du service `commandes`, dans le namespace `ventes`. Des Pods restent en `Pending`, alors que les nœuds sont peu utilisés.

L'équipe a mesuré la consommation réelle d'un Pod `commandes` : environ **200m** de CPU au pic (0,2 CPU).

Votre mission :

1. lire pourquoi le scheduler ne place pas ces Pods ;
2. comprendre pourquoi l'un des nœuds est écarté, et le laisser tel quel ;
3. corriger la request CPU pour que tous les réplicas soient placés.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer.
