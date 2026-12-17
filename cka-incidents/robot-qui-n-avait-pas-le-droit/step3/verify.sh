#!/bin/bash
sa=system:serviceaccount:outils:deployeur
[ "$(kubectl get rolebinding deploiement -n tarifs -o jsonpath='{.roleRef.kind}/{.roleRef.name}')" = "ClusterRole/edit" ] || exit 1
[ "$(kubectl get rolebinding deploiement -n tarifs -o jsonpath='{range .subjects[*]}{.kind}:{.namespace}:{.name} {end}' | xargs)" = "ServiceAccount:outils:deployeur" ] || exit 1
[ "$(kubectl auth can-i create deployments -n tarifs --as $sa)" = "yes" ] || exit 1
# aucun droit supplémentaire : pas de droits dans kube-system, pas de cluster-admin
[ "$(kubectl auth can-i create deployments -n kube-system --as $sa)" = "no" ] || exit 1
[ "$(kubectl auth can-i '*' '*' --all-namespaces --as $sa)" = "no" ] || exit 1
kubectl get deployment tarifs-api -n tarifs &>/dev/null
