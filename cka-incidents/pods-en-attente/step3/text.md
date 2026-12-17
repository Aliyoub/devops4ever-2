Chaque Pod demande au moins 1 CPU, mais en consomme environ 200m. Fixez la request CPU du conteneur `commandes` à **`300m`** : le pic mesuré, avec une marge.

Ne retirez pas le taint du plan de contrôle, et n'ajoutez pas de toleration : tous les réplicas doivent tourner sur `node01`.

Puis vérifiez que plus aucun Pod n'est en `Pending` :

```plain
kubectl get pods -o wide
```{{exec}}

<details><summary>Solution</summary>

En production, on corrige le manifeste dans Git, puis on l'applique. Ici :

```plain
kubectl set resources deployment/commandes -c commandes --requests=cpu=300m
```{{exec}}

```plain
kubectl rollout status deployment/commandes
```{{exec}}

</details>
