Le correctif est urgent et la coupure interdite. Augmentez la limite `limits.memory` du quota pour faire la place **d'un Pod de plus** (2Gi), celui de `maxSurge`. Ne supprimez pas le quota.

Puis suivez la mise à jour :

```plain
kubectl rollout status deployment/catalogue --timeout=180s
```{{exec}}

<details><summary>Solution</summary>

```plain
kubectl patch resourcequota quota-catalogue -p '{"spec":{"hard":{"limits.memory":"10Gi"}}}'
```{{exec}}

```plain
kubectl describe quota
```{{exec}}

Le contrôleur réessaie la création : le nouveau Pod apparaît, devient prêt, un ancien s'arrête, et ainsi de suite.

```plain
kubectl rollout status deployment/catalogue --timeout=180s
```{{exec}}

Si vous n'aviez rien fait, après `progressDeadlineSeconds` (600 s par défaut), la condition `Progressing` serait passée à `False` avec la raison `ProgressDeadlineExceeded`. Kubernetes signale le blocage, mais ne fait rien d'autre.

</details>
