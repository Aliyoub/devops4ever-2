Le namespace courant est déjà `ventes`. Des Pods restent en `Pending` (selon la taille de la machine, parfois tous) :

```plain
kubectl get pods -o wide
```{{exec}}

`Pending` signifie que le Pod n'a pu être placé sur aucun nœud. Lisez les messages du scheduler pour l'un de ces Pods :

```plain
kubectl describe pod $(kubectl get pods --field-selector=status.phase=Pending -o name | head -1) | grep -A6 Events
```{{exec}}

**À faire :** écrivez dans `/root/raison.txt` la **raison** de l'événement affiché (la colonne Reason).

<details><summary>Solution</summary>

L'événement est `FailedScheduling`, avec un message du type « Insufficient cpu » pour l'un des nœuds et un taint non toléré pour l'autre.

```plain
echo FailedScheduling > /root/raison.txt
```{{exec}}

</details>
