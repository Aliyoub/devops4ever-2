#!/bin/bash
ns=ventes
[ "$(kubectl get deploy commandes -n $ns -o jsonpath='{.spec.template.spec.containers[0].resources.requests.cpu}')" = "300m" ] || exit 1
[ -z "$(kubectl get deploy commandes -n $ns -o jsonpath='{.spec.template.spec.tolerations}')" ] || exit 1
kubectl get node controlplane -o jsonpath='{.spec.taints[*].key}' | grep -q node-role.kubernetes.io/control-plane || exit 1
kubectl rollout status deployment/commandes -n $ns --timeout=30s &>/dev/null || exit 1
! kubectl get pods -n $ns --field-selector=status.phase=Pending -o name | grep -q .
