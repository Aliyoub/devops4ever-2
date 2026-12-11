Depuis `controlplane`, **sans certificat ni jeton**, interrogez l'API du kubelet de `node01` :

```plain
curl -sk https://node01:10250/pods | head -c 400; echo
```{{exec}}

Puis le port en lecture seule, en HTTP simple :

```plain
curl -s http://node01:10255/pods | head -c 400; echo
```{{exec}}

Vous obtenez la liste des Pods du nœud, sans vous être identifié. Or l'API du kubelet ne sert pas qu'à lire : elle permet aussi d'exécuter des commandes dans les conteneurs du nœud.

**À faire :** écrivez dans `/root/code-http.txt` le code HTTP que renvoie actuellement `https://node01:10250/pods` à une requête anonyme.

<details><summary>Solution</summary>

```plain
curl -sk -o /dev/null -w '%{http_code}' https://node01:10250/pods > /root/code-http.txt; cat /root/code-http.txt; echo
```{{exec}}

Le code est `200` : la requête anonyme est acceptée.

</details>
