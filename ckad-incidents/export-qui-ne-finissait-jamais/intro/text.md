# L'export qui ne finissait jamais

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/ckad/l-export-qui-ne-finissait-jamais). Cas fictif, à reproduire dans un cluster jetable.*

Dans le namespace `compta`, le CronJob `export-comptable` lance l'export comptable. Pour cet exercice, il tourne **toutes les deux minutes** au lieu de chaque nuit.

On vient d'ajouter au Pod un second conteneur, `expediteur-journaux`, qui envoie les traces de l'export vers la plateforme centrale. Depuis, aucun nouvel export n'est lancé.

Votre mission :

1. trouver ce qui empêche le Job de se terminer ;
2. corriger le CronJob pour que l'expéditeur ne bloque plus les exports ;
3. débloquer la situation et lancer un export de rattrapage.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer. La préparation prend environ trois minutes.
