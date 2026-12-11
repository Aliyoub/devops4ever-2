L'outil de supervision (ServiceAccount `collecteur` du namespace `supervision`) a reçu `get` sur `nodes/proxy` « pour lire les métriques ». Vérifiez :

```plain
kubectl auth can-i get nodes --subresource=proxy --as=system:serviceaccount:supervision:collecteur
```{{exec}}

Attention : `get` sur `nodes/proxy` **n'est pas un droit en lecture seule**. Certains points d'accès du kubelet acceptent des WebSockets ouverts par une requête `GET` : ce droit permet d'exécuter des commandes dans tous les conteneurs du nœud.

**À faire :** modifiez le ClusterRole `supervision-noeuds` pour remplacer `nodes/proxy` par `nodes/metrics` et `nodes/stats`, qui suffisent à la supervision. Gardez `get` et `list` sur `nodes`.

<details><summary>Solution</summary>

```plain
kubectl apply -f - <<'YAML'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: supervision-noeuds
rules:
- apiGroups: [""]
  resources: ["nodes", "nodes/metrics", "nodes/stats"]
  verbs: ["get", "list"]
YAML
```{{exec}}

```plain
kubectl auth can-i get nodes --subresource=proxy --as=system:serviceaccount:supervision:collecteur
kubectl auth can-i get nodes --subresource=metrics --as=system:serviceaccount:supervision:collecteur
```{{exec}}

</details>
