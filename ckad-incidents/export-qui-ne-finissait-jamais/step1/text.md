Le namespace courant est déjà `compta`.

```plain
kubectl get cronjob export-comptable
kubectl get jobs
```{{exec}}

Un seul Job, toujours actif (`COMPLETIONS 0/1`), même après plusieurs créneaux de deux minutes. Regardez son Pod :

```plain
kubectl get pods
```{{exec}}

```plain
kubectl get pods -o jsonpath='{range .items[0].status.containerStatuses[*]}{.name}{"  "}{.state}{"\n"}{end}'
```{{exec}}

Le conteneur `export` est terminé (`Completed`, code 0) : l'export a réussi. Pourtant le Job ne finit pas.

**À faire :** écrivez dans `/root/coupable.txt` le nom du conteneur qui empêche le Job de se terminer.

<details><summary>Solution</summary>

Un Pod ne passe en phase `Succeeded` que lorsque **tous** ses conteneurs se sont terminés avec succès. `expediteur-journaux` est une boucle sans fin : le Pod reste en marche, le Job ne se termine jamais.

Et comme le CronJob a `concurrencyPolicy: Forbid`, chaque nouveau créneau est sauté tant que l'exécution précédente n'est pas terminée :

```plain
kubectl get cronjob export-comptable -o jsonpath='{.spec.concurrencyPolicy}'; echo
```{{exec}}

```plain
echo expediteur-journaux > /root/coupable.txt
```{{exec}}

</details>
