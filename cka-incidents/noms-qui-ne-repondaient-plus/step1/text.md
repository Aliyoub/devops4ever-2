Suivez la démarche de la page officielle « Debugging DNS Resolution ». Un Pod de test `dnsutils` tourne dans le namespace `default`. Essayez de résoudre le nom du Service `kubernetes` :

```plain
kubectl exec -i -t dnsutils -- nslookup kubernetes.default.svc.cluster.local
```{{exec}}

La résolution échoue. La configuration DNS du Pod est-elle en cause ?

```plain
kubectl exec -ti dnsutils -- cat /etc/resolv.conf
```{{exec}}

Le `nameserver` désigne le Service DNS du cluster, et la ligne `search` liste les suffixes de recherche : la configuration du Pod est correcte.

**À faire :** écrivez dans `/root/nameserver.txt` l'adresse IP indiquée par `nameserver`.

<details><summary>Solution</summary>

```plain
kubectl exec dnsutils -- awk '/^nameserver/{print $2}' /etc/resolv.conf > /root/nameserver.txt
```{{exec}}

</details>
