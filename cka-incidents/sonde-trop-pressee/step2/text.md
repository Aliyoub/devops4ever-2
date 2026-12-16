Avant de corriger, rétablissez le service : revenez à la révision précédente du Deployment, dont l'historique est conservé.

```plain
kubectl rollout history deployment/catalogue
```{{exec}}

<details><summary>Solution</summary>

```plain
kubectl rollout undo deployment/catalogue
```{{exec}}

```plain
kubectl rollout status deployment/catalogue
```{{exec}}

Les Pods de la version 2 démarrent vite et restent stables.

</details>
