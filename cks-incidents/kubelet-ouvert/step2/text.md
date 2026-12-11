Ouvrez un terminal sur le nœud et regardez comment le kubelet est lancé :

```plain
ssh node01
```{{exec}}

```plain
ps -ef | grep [k]ubelet | tr ' ' '\n' | grep -E 'anonymous|authorization-mode|read-only-port|--config'
```{{exec}}

Le kubelet a bien un fichier de configuration (`--config`). Regardez ce qu'il contient :

```plain
grep -A3 -E '^authentication|^authorization' /var/lib/kubelet/config.yaml
```{{exec}}

Le fichier est sûr… mais **un paramètre de ligne de commande l'emporte sur la même valeur du fichier**. Trouvez d'où viennent ces paramètres :

```plain
systemctl cat kubelet | grep -E 'EnvironmentFile|KUBELET_EXTRA_ARGS'
```{{exec}}

**À faire :** écrivez dans `/root/source-parametres.txt` (sur `controlplane`) le chemin du fichier qui ajoute ces paramètres au kubelet.

<details><summary>Solution</summary>

Les paramètres sont dans la variable `KUBELET_EXTRA_ARGS` du fichier `/etc/default/kubelet` :

```plain
cat /etc/default/kubelet
```{{exec}}

Revenez sur `controlplane` et notez la réponse :

```plain
exit
```{{exec}}

```plain
echo /etc/default/kubelet > /root/source-parametres.txt
```{{exec}}

</details>
