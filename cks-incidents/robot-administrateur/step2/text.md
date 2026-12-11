Le robot a pu être utilisé par quelqu'un d'autre : son jeton de longue durée, stocké dans un Secret, a fuité. Contenez l'incident :

1. supprimez le ClusterRoleBinding `support-temporaire` ;
2. supprimez le Secret `robot-equipes-token` du namespace `onboarding`. Pour ce type de jeton, l'API le vérifie contre le Secret : le supprimer l'invalide immédiatement.

Dans un vrai incident, vous reliriez ensuite le journal d'audit pour savoir tout ce qui a été fait avec ces droits, et vous changeriez les Secrets exposés (ici, celui du namespace `paiement`).

<details><summary>Solution</summary>

```plain
kubectl delete clusterrolebinding support-temporaire
```{{exec}}

```plain
kubectl delete secret robot-equipes-token -n onboarding
```{{exec}}

</details>
