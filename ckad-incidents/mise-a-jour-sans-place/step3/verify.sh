#!/bin/bash
ns=catalogue; d=catalogue
[ "$(kubectl get resourcequota quota-catalogue -n $ns -o jsonpath='{.spec.hard.limits\.memory}')" = "8Gi" ] || exit 1
[ "$(kubectl get deploy $d -n $ns -o jsonpath='{.spec.strategy.rollingUpdate.maxSurge}')" = "0" ] || exit 1
[ "$(kubectl get deploy $d -n $ns -o jsonpath='{.spec.strategy.rollingUpdate.maxUnavailable}')" = "1" ] || exit 1
kubectl get deploy $d -n $ns -o jsonpath='{.spec.template.metadata.annotations.kubectl\.kubernetes\.io/restartedAt}' | grep -q . || exit 1
kubectl rollout status deployment/$d -n $ns --timeout=20s &>/dev/null || exit 1
[ "$(kubectl get deploy $d -n $ns -o jsonpath='{.status.updatedReplicas}')" = "4" ] || exit 1
[ "$(kubectl get deploy $d -n $ns -o jsonpath='{.status.readyReplicas}')" = "4" ] || exit 1
