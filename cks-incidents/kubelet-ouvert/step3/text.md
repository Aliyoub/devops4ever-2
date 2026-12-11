Sur `node01`, retirez de `/etc/default/kubelet` les trois paramètres de sécurité :

- `--anonymous-auth=true`
- `--authorization-mode=AlwaysAllow`
- `--read-only-port=10255`

Conservez les autres paramètres éventuels de la ligne. Redémarrez ensuite le kubelet. Le fichier `/var/lib/kubelet/config.yaml` reprend alors la main : accès anonyme désactivé, autorisation en mode `Webhook`.

Vérifiez depuis `controlplane` :

```plain
curl -sk -o /dev/null -w '%{http_code}\n' https://node01:10250/pods
```{{exec}}

```plain
curl -s --max-time 3 http://node01:10255/pods || echo "port fermé"
```{{exec}}

```plain
kubectl logs -n calcul moteur-calcul --tail=3
```{{exec}}

La requête anonyme doit recevoir `401`, le port 10255 doit être fermé, et `kubectl logs` doit toujours fonctionner : le serveur d'API s'authentifie auprès du kubelet avec son propre certificat client.

<details><summary>Solution</summary>

```plain
ssh node01 "sed -i -E 's/ ?--anonymous-auth=true| ?--authorization-mode=AlwaysAllow| ?--read-only-port=10255//g' /etc/default/kubelet && cat /etc/default/kubelet && systemctl restart kubelet"
```{{exec}}

Attendez quelques secondes que le kubelet redémarre, puis relancez les trois vérifications.

</details>
