Le namespace courant est déjà `livraison`. Suivez l'ordre de la page officielle « Debug Services ». Le Service existe-t-il, et comment est-il défini ?

```plain
kubectl get service suivi-colis -o yaml
```{{exec}}

A-t-il des endpoints ? Les EndpointSlices d'un Service portent le label `kubernetes.io/service-name` :

```plain
kubectl get endpointslices -l kubernetes.io/service-name=suivi-colis
```{{exec}}

La colonne ENDPOINTS affiche `<unset>` : la tranche existe, mais ne contient aucune adresse. Comparez le sélecteur du Service aux labels des Pods :

```plain
kubectl get pods --show-labels
```{{exec}}

**À faire :** écrivez dans `/root/cle-des-pods.txt` la **clé** du label qui identifie ces Pods (la clé seule, sans `=` ni valeur).

<details><summary>Solution</summary>

Le Service sélectionne `app=suivi-colis`, mais les Pods portent `application=suivi-colis`. `app` et `application` sont deux clés différentes : le Service ne sélectionne aucun Pod.

```plain
echo application > /root/cle-des-pods.txt
```{{exec}}

</details>
