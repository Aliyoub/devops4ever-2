Quelqu'un a réglé CoreDNS sur zéro réplica. Si vous le relancez tout de suite, la cause risque de recommencer. Cherchez la « tâche d'économie » évoquée par l'équipe :

```plain
kubectl get cronjobs -A
```{{exec}}

Lisez ce qu'elle fait, et quel compte de service elle utilise :

```plain
kubectl get cronjob economies-composants -n plateforme -o yaml
```{{exec}}

Elle ramène le Deployment `coredns` à zéro toutes les 2 minutes, grâce aux droits de son compte de service sur `deployments/scale` dans `kube-system`.

**À faire :** suspendez ce CronJob, sans le supprimer, pour que l'équipe plateforme puisse l'examiner.

<details><summary>Solution</summary>

Le champ `.spec.suspend` d'un CronJob, à `true`, empêche la création de nouveaux Jobs :

```plain
kubectl patch cronjob economies-composants -n plateforme -p '{"spec":{"suspend":true}}'
```{{exec}}

Retirer ensuite au compte `economies` ses droits sur `kube-system` limite la portée de la tâche, une fois l'examen fait.

</details>
