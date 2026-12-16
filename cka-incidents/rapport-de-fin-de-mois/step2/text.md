Sans option, `kubectl logs` affiche l'instance qui vient de redémarrer. Pour lire celle qui a planté, ajoutez `--previous` :

```plain
kubectl logs deployment/facturation --previous
```{{exec}}

Les journaux s'arrêtent net, sans message d'erreur : le processus a été tué de l'extérieur. C'est typique d'un arrêt pour dépassement de mémoire.

**À faire :** écrivez dans `/root/option.txt` l'option de `kubectl logs` qui affiche l'instance précédente du conteneur.

<details><summary>Solution</summary>

```plain
printf '%s\n' --previous > /root/option.txt
```{{exec}}

</details>
