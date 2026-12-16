# Le rapport de fin de mois

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cka/le-rapport-de-fin-de-mois). Cas fictif, à reproduire dans un cluster jetable.*

C'est le dernier soir du mois. Le Pod du traitement de `facturation`, dans le namespace `compta`, redémarre en boucle. Le reste du mois, tout allait bien.

L'équipe vous donne une information : le traitement de fin de mois charge environ **300 Mo** de commandes en mémoire.

Votre mission :

1. trouver la raison exacte de l'arrêt du conteneur ;
2. lire les journaux de l'instance qui a planté ;
3. corriger les ressources mémoire du Deployment pour couvrir ce besoin.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer.
