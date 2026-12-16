Prouvez que le Service répond, en l'appelant **par son nom** depuis un Pod de test du namespace :

```plain
kubectl run test --rm -it --restart=Never --image=busybox:1.36 -- wget -qO- -T 5 http://suivi-colis
```{{exec}}

Vous devez voir la page d'accueil de nginx (« Welcome to nginx! »).

Cliquez ensuite sur **Check** : la vérification refait le même appel.
