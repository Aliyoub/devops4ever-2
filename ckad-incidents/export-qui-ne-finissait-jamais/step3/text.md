Le Job bloqué tourne toujours avec l'ancien modèle, et `Forbid` continue de sauter les créneaux. Supprimez-le, puis lancez à la main un export de rattrapage nommé `export-rattrapage`, à partir du CronJob :

```plain
kubectl get jobs
```{{exec}}

<details><summary>Solution</summary>

```plain
kubectl delete job $(kubectl get jobs -o name | grep -v export-rattrapage | head -1 | cut -d/ -f2)
```{{exec}}

```plain
kubectl create job export-rattrapage --from=cronjob/export-comptable
```{{exec}}

```plain
kubectl wait --for=condition=complete job/export-rattrapage --timeout=120s
kubectl get job export-rattrapage
```{{exec}}

`COMPLETIONS 1/1` : l'export se termine, puis le kubelet arrête le sidecar. Les journaux de l'expéditeur montrent les deux lignes de l'export :

```plain
kubectl logs job/export-rattrapage -c expediteur-journaux
```{{exec}}

</details>
