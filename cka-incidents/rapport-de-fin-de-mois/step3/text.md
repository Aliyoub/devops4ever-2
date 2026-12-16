Le traitement a besoin d'environ 300 Mo. Ne supprimez pas la limite : sans limite mémoire, un conteneur peut utiliser toute la mémoire disponible de son nœud, au détriment des autres applications.

Le scheduler place les Pods d'après leurs **requests**, pas d'après leur consommation réelle. Fixez donc les deux valeurs à partir du besoin réel :

- request mémoire d'**au moins `320Mi`** ;
- limite mémoire d'**au moins `384Mi`**, pour garder une marge.

Puis vérifiez que le Pod reste `Running`, sans nouveau redémarrage :

```plain
kubectl get pods -w
```{{exec}}

(`Ctrl+C` pour arrêter l'observation.)

<details><summary>Solution</summary>

En production, on corrige le manifeste dans Git, puis on l'applique. Ici :

```plain
kubectl set resources deployment/facturation -c facturation --requests=memory=320Mi --limits=memory=384Mi
```{{exec}}

```plain
kubectl rollout status deployment/facturation
```{{exec}}

</details>
