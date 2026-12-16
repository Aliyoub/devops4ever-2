Le namespace courant est déjà `boutique`. Les Pods de la version 3 redémarrent :

```plain
kubectl get pods
```{{exec}}

Lisez les événements d'un de ces Pods :

```plain
kubectl describe pod -l app=catalogue | grep -A15 Events
```{{exec}}

Vous voyez des événements `Unhealthy` (« Liveness probe failed »), puis `Killing` (« failed liveness probe, will be restarted »).

Regardez les réglages de la sonde de liveness dans `/root/catalogue-v3.yaml`. Valeurs par défaut : `periodSeconds` 10 s, `failureThreshold` 3. La documentation recommande une sonde de démarrage quand un conteneur met plus de `initialDelaySeconds + failureThreshold × periodSeconds` à démarrer. Que vaut ce seuil ici ?

**À faire :** écrivez dans `/root/delai.txt` ce délai, en secondes (un nombre).

<details><summary>Solution</summary>

10 + 3 × 10 = **40 secondes**. La version 3 met 60 secondes à démarrer, bien au-delà : la liveness échoue trois fois de suite, le kubelet tue le conteneur avant la fin de son démarrage, puis le redémarre, en boucle.

```plain
echo 40 > /root/delai.txt
```{{exec}}

</details>
