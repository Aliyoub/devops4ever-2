Ne changez pas les réglages de la liveness. La documentation recommande plutôt d'ajouter une **sonde de démarrage** (`startupProbe`), sur la même vérification : tant qu'elle n'a pas réussi, Kubernetes n'exécute ni la liveness ni la readiness.

Modifiez `/root/catalogue-v3.yaml` pour ajouter au conteneur :

- une `startupProbe` `httpGet` sur `/`, port `80`, avec `failureThreshold × periodSeconds` d'**au moins 90 secondes** (le pire cas mesuré, avec une marge) ;
- une `readinessProbe` `httpGet` sur `/`, port `80`, pour que le Pod ne reçoive du trafic qu'une fois prêt.

Appliquez le fichier, puis suivez le déploiement (comptez environ deux minutes) :

```plain
kubectl rollout status deployment/catalogue --timeout=300s
```{{exec}}

<details><summary>Solution</summary>

Ajoutez sous `livenessProbe`, au même niveau d'indentation :

```yaml
        startupProbe:
          httpGet:
            path: /
            port: 80
          failureThreshold: 30
          periodSeconds: 10
        readinessProbe:
          httpGet:
            path: /
            port: 80
```

Avec `failureThreshold: 30` et `periodSeconds: 10`, l'application a jusqu'à 5 minutes pour démarrer.

```plain
kubectl apply -f /root/catalogue-v3.yaml
```{{exec}}

```plain
kubectl rollout status deployment/catalogue --timeout=300s
```{{exec}}

</details>
