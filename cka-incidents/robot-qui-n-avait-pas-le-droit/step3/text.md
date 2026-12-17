Corrigez le **sujet** du RoleBinding `deploiement` de `tarifs`, pour qu'il désigne le ServiceAccount `deployeur` du namespace `outils`. Gardez le même rôle, `edit`, et n'accordez aucun autre droit.

La liste des sujets d'un binding peut être modifiée. Son `roleRef`, en revanche, est immuable : pour changer de rôle, il faudrait supprimer et recréer le binding.

Puis prouvez la correction, avec l'identité du robot :

```plain
kubectl auth can-i create deployments -n tarifs --as system:serviceaccount:outils:deployeur
```{{exec}}

```plain
kubectl create deployment tarifs-api -n tarifs --image=nginx:1.27-alpine --as system:serviceaccount:outils:deployeur
```{{exec}}

<details><summary>Solution</summary>

En production, on corrige le modèle dans Git, puis on applique. Ici, un patch remplace la liste des sujets :

```plain
kubectl patch rolebinding deploiement -n tarifs --type=json -p='[{"op":"replace","path":"/subjects","value":[{"kind":"ServiceAccount","name":"deployeur","namespace":"outils"}]}]'
```{{exec}}

```plain
kubectl auth can-i create deployments -n tarifs --as system:serviceaccount:outils:deployeur
```{{exec}}

```plain
kubectl create deployment tarifs-api -n tarifs --image=nginx:1.27-alpine --as system:serviceaccount:outils:deployeur
```{{exec}}

</details>
