L'équipe plateforme n'accorde la hausse du quota que pour l'urgence : remettez `limits.memory` à **8Gi**.

Les prochaines mises à jour devront passer sans place supplémentaire. Modifiez la stratégie du Deployment pour que le contrôleur arrête d'abord un ancien Pod avant d'en créer un nouveau : `maxSurge: 0` et `maxUnavailable: 1`. Vous acceptez ainsi de tourner à 3 Pods pendant la mise à jour.

Vérifiez ensuite qu'une mise à jour passe avec le quota plein, en relançant les Pods :

```plain
kubectl rollout restart deployment/catalogue
```{{exec}}

```plain
kubectl rollout status deployment/catalogue --timeout=180s
```{{exec}}

<details><summary>Solution</summary>

```plain
kubectl patch resourcequota quota-catalogue -p '{"spec":{"hard":{"limits.memory":"8Gi"}}}'
```{{exec}}

```plain
kubectl patch deployment catalogue -p '{"spec":{"strategy":{"rollingUpdate":{"maxSurge":0,"maxUnavailable":1}}}}'
```{{exec}}

```plain
kubectl rollout restart deployment/catalogue
kubectl rollout status deployment/catalogue --timeout=180s
```{{exec}}

Le quota n'est jamais dépassé : il y a au plus 4 Pods à la fois.

</details>
