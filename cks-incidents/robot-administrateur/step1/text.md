Commencez par regarder qui possède `cluster-admin`, et ce que permet le rôle du robot.

```plain
kubectl get clusterrolebindings -o wide | grep cluster-admin
```{{exec}}

```plain
kubectl get clusterrole robot-equipes -o yaml
```{{exec}}

RBAC empêche normalement de créer un lien vers un rôle dont on ne possède pas toutes les permissions… **sauf** si l'on a le verbe `bind` sur ce rôle. Vérifiez si le robot l'a, en empruntant son identité avec `--as` :

```plain
kubectl auth can-i bind clusterroles/cluster-admin --as=system:serviceaccount:onboarding:robot-equipes
```{{exec}}

**À faire :** écrivez le nom du ClusterRoleBinding suspect dans le fichier `/root/binding-suspect.txt`.

<details><summary>Solution</summary>

Le ClusterRole `robot-equipes` accorde `verbs: ["*"]` sur `resources: ["*"]` du groupe `rbac.authorization.k8s.io`. Le joker couvre aussi les verbes particuliers `bind` et `escalate` : le robot pouvait donc lier `cluster-admin` à n'importe qui, lui compris.

```plain
echo support-temporaire > /root/binding-suspect.txt
```{{exec}}

</details>
