Le namespace courant est déjà `compta`. Observez le Pod : la colonne RESTARTS augmente, et le statut passe par `CrashLoopBackOff`.

```plain
kubectl get pods
```{{exec}}

`CrashLoopBackOff` est un symptôme, pas une cause. Lisez la raison du dernier arrêt du conteneur :

```plain
kubectl describe pod -l app=facturation
```{{exec}}

Cherchez la section **Last State** du conteneur.

**À faire :** écrivez dans `/root/raison.txt` la **Reason** du dernier arrêt, et dans `/root/code.txt` son **Exit Code**.

<details><summary>Solution</summary>

Last State : `Terminated`, Reason : `OOMKilled`, Exit Code : `137`. Le conteneur a dépassé sa limite mémoire de `256Mi` et a été arrêté, puis redémarré par le kubelet.

```plain
echo OOMKilled > /root/raison.txt; echo 137 > /root/code.txt
```{{exec}}

</details>
