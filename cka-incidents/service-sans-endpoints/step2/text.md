Le sélecteur d'un Deployment ne peut plus être modifié après sa création : corrigez donc le **Service**, pour qu'il sélectionne `application=suivi-colis`.

Puis vérifiez que les EndpointSlices référencent maintenant les 3 Pods :

```plain
kubectl get endpointslices -l kubernetes.io/service-name=suivi-colis
```{{exec}}

<details><summary>Solution</summary>

En production, on corrige le manifeste dans Git, puis on l'applique. Ici, un patch suffit. Le patch JSON remplace tout le sélecteur, ce qui retire l'ancienne clé `app` :

```plain
kubectl patch service suivi-colis --type=json -p='[{"op":"replace","path":"/spec/selector","value":{"application":"suivi-colis"}}]'
```{{exec}}

```plain
kubectl get endpointslices -l kubernetes.io/service-name=suivi-colis
```{{exec}}

</details>
