Le DNS du cluster est assuré par **CoreDNS**. Ses Pods portent le label `k8s-app=kube-dns`, et son Service s'appelle `kube-dns`, par compatibilité avec l'ancien kube-dns.

```plain
kubectl get pods --namespace=kube-system -l k8s-app=kube-dns
```{{exec}}

```plain
kubectl get endpointslice -l kubernetes.io/service-name=kube-dns --namespace=kube-system
```{{exec}}

Aucun Pod, et pas d'endpoints : le Service `kube-dns` ne mène nulle part. Regardez le Deployment :

```plain
kubectl get deployment coredns -n kube-system
```{{exec}}

**À faire :** écrivez dans `/root/replicas.txt` le nombre de réplicas **demandé** par le Deployment `coredns`.

<details><summary>Solution</summary>

Le Deployment affiche `0/0` : il est réglé sur zéro réplica.

```plain
kubectl get deployment coredns -n kube-system -o jsonpath='{.spec.replicas}' > /root/replicas.txt
```{{exec}}

</details>
