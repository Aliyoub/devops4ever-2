Prouvez que le robot fait son travail, et rien de plus. En empruntant son identité :

1. donnez le rôle `edit` à l'utilisateur `alice` dans le namespace `equipe-nouvelle`, avec un RoleBinding nommé `alice-edit` ;
2. essayez de donner le rôle `admin` à `alice` (RoleBinding `alice-admin`) : la création doit être **refusée**.

Enfin, comparez ce que le robot peut faire à ce qu'il doit faire :

```plain
kubectl auth can-i --list -n equipe-nouvelle --as=system:serviceaccount:onboarding:robot-equipes
```{{exec}}

<details><summary>Solution</summary>

```plain
kubectl create rolebinding alice-edit -n equipe-nouvelle --clusterrole=edit --user=alice --as=system:serviceaccount:onboarding:robot-equipes
```{{exec}}

```plain
kubectl create rolebinding alice-admin -n equipe-nouvelle --clusterrole=admin --user=alice --as=system:serviceaccount:onboarding:robot-equipes
```{{exec}}

La seconde commande échoue : le robot ne possède pas les permissions du rôle `admin`, et n'a pas le verbe `bind` dessus.

</details>
