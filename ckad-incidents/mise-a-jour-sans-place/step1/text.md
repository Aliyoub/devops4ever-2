Le namespace courant est déjà `catalogue`. La mise à jour est bloquée :

```plain
kubectl rollout status deployment/catalogue --timeout=10s
```{{exec}}

```plain
kubectl get pods
```{{exec}}

Seuls les 4 anciens Pods sont là : aucun nouveau, même pas en `Pending`. Le problème n'est donc pas l'ordonnanceur : le Pod n'existe pas. Lisez les conditions du Deployment :

```plain
kubectl describe deployment catalogue | grep -A6 Conditions
```{{exec}}

```plain
kubectl get deployment catalogue -o jsonpath='{.status.conditions[?(@.type=="ReplicaFailure")].message}'; echo
```{{exec}}

**À faire :** écrivez dans `/root/quota.txt` le nom de l'objet qui refuse la création du nouveau Pod.

<details><summary>Solution</summary>

Le message indique `exceeded quota: quota-catalogue` :

```plain
kubectl describe quota
```{{exec}}

`limits.memory` : 8Gi utilisés sur 8Gi. Les 4 Pods à 2Gi remplissent le quota. Avec `maxUnavailable: 0`, le contrôleur doit d'abord créer un cinquième Pod (`maxSurge: 1`), que le quota refuse (erreur 403 `Forbidden`). Le Deployment, lui, a bien été accepté : c'est la création des Pods qui échoue.

```plain
echo quota-catalogue > /root/quota.txt
```{{exec}}

</details>
