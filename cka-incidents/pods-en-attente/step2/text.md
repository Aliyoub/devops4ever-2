Le scheduler raisonne sur les **requests**, pas sur la consommation réelle : il refuse un placement si la somme des requests dépasse la capacité allouable du nœud, même si le nœud est peu utilisé. Regardez ce qui est réservé sur `node01` :

```plain
kubectl describe node node01 | grep -A12 "Allocated resources"
```{{exec}}

Le message du scheduler parle aussi d'un **taint**. Cherchez-le :

```plain
kubectl describe node controlplane | grep Taints
```{{exec}}

Ce taint `NoSchedule` réserve le plan de contrôle à ses composants : on ne le retire pas pour faire de la place aux applications.

**À faire :** écrivez dans `/root/taint.txt` la **clé** de ce taint (sans `=`, sans `:` ni effet).

<details><summary>Solution</summary>

```plain
echo node-role.kubernetes.io/control-plane > /root/taint.txt
```{{exec}}

</details>
