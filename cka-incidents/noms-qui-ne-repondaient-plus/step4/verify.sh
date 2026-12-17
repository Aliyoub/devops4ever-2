#!/bin/bash
[ "$(kubectl get deploy coredns -n kube-system -o jsonpath='{.spec.replicas}')" = "2" ] || exit 1
[ "$(kubectl get cronjob economies-composants -n plateforme -o jsonpath='{.spec.suspend}')" = "true" ] || exit 1
kubectl rollout status deployment/coredns -n kube-system --timeout=30s &>/dev/null || exit 1
ip=$(kubectl get svc kubernetes -n default -o jsonpath='{.spec.clusterIP}')
# busybox affiche aussi l'adresse du serveur DNS : on exige l'adresse du Service kubernetes dans la réponse
kubectl exec dnsutils -- nslookup kubernetes.default.svc.cluster.local 2>/dev/null | grep -Eq "Address:?[[:space:]]+$ip(\s|$)"
