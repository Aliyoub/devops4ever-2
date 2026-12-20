#!/bin/bash
ns=catalogue
kubectl get resourcequota quota-catalogue -n $ns -o jsonpath='{.spec.hard.limits\.memory}' | grep -q . || exit 1
[ "$(kubectl get deploy catalogue -n $ns -o jsonpath='{.spec.template.spec.containers[0].image}')" = "nginx:1.28-alpine" ] || exit 1
kubectl rollout status deployment/catalogue -n $ns --timeout=20s &>/dev/null || exit 1
[ "$(kubectl get deploy catalogue -n $ns -o jsonpath='{.status.updatedReplicas}')" = "4" ] || exit 1
[ "$(kubectl get deploy catalogue -n $ns -o jsonpath='{.status.readyReplicas}')" = "4" ] || exit 1
