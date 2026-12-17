Remettez CoreDNS en route avec **2 réplicas** :

```plain
kubectl get pods --namespace=kube-system -l k8s-app=kube-dns -w
```{{exec}}

(`Ctrl+C` pour arrêter l'observation, une fois les Pods `Running`.)

Puis refaites le test de résolution :

```plain
kubectl exec -i -t dnsutils -- nslookup kubernetes.default.svc.cluster.local
```{{exec}}

<details><summary>Solution</summary>

```plain
kubectl scale deployment coredns -n kube-system --replicas=2
```{{exec}}

```plain
kubectl rollout status deployment/coredns -n kube-system
```{{exec}}

```plain
kubectl exec -i -t dnsutils -- nslookup kubernetes.default.svc.cluster.local
```{{exec}}

</details>
