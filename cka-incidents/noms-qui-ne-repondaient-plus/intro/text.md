# Les noms qui ne répondaient plus

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cka/les-noms-qui-ne-repondaient-plus). Cas fictif, à reproduire dans un cluster jetable.*

Ce matin, toutes les applications échouent en même temps à joindre leurs services : « nom introuvable ». Aucun Pod applicatif n'a redémarré, aucun déploiement n'a eu lieu.

Un indice : la semaine dernière, l'équipe plateforme a installé une tâche planifiée pour « faire des économies » sur les composants du cluster.

Votre mission :

1. vérifier si la résolution DNS fonctionne depuis un Pod ;
2. trouver pourquoi le DNS du cluster ne répond plus ;
3. neutraliser la cause, pour que l'incident ne revienne pas ;
4. rétablir le DNS et prouver que les noms répondent.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer.
