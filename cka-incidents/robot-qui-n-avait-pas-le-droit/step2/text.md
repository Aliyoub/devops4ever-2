Les permissions RBAC s'additionnent : il n'existe pas de règle d'interdiction. Un refus signifie qu'**aucune** règle n'accorde le droit. Comparez les deux RoleBindings :

```plain
kubectl describe rolebinding deploiement -n recette
```{{exec}}

```plain
kubectl describe rolebinding deploiement -n tarifs
```{{exec}}

Les deux font référence au même ClusterRole `edit`. Un RoleBinding qui référence un ClusterRole n'accorde ses droits que dans son propre namespace : c'est ainsi qu'on réutilise un même rôle dans plusieurs namespaces. Regardez la colonne **Namespace** des sujets.

**À faire :** écrivez dans `/root/sujet-errone.txt` le namespace, erroné, du ServiceAccount désigné dans le RoleBinding de `tarifs`.

<details><summary>Solution</summary>

Le modèle a utilisé le namespace du RoleBinding pour le sujet : il désigne `tarifs/deployeur`, un compte qui n'existe pas, au lieu de `outils/deployeur`.

```plain
echo tarifs > /root/sujet-errone.txt
```{{exec}}

</details>
