Le robot n'a besoin que de deux choses :

- **créer des RoleBindings** dans les namespaces des équipes ;
- **lier les ClusterRoles `edit` et `view`**, et aucun autre.

Remplacez le contenu du ClusterRole `robot-equipes` par deux règles précises, **sans aucune étoile** :

- `create` sur `rolebindings` ;
- `bind` sur `clusterroles`, limité par `resourceNames` à `edit` et `view`.

Gardez le ClusterRoleBinding `robot-equipes`, qui relie ce rôle au robot.

<details><summary>Solution</summary>

```plain
kubectl apply -f - <<'YAML'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: robot-equipes
rules:
- apiGroups: ["rbac.authorization.k8s.io"]
  resources: ["rolebindings"]
  verbs: ["create"]
- apiGroups: ["rbac.authorization.k8s.io"]
  resources: ["clusterroles"]
  verbs: ["bind"]
  resourceNames: ["edit", "view"]
YAML
```{{exec}}

C'est l'exemple « role-grantor » de la documentation Kubernetes, appliqué à toutes les équipes.

</details>
