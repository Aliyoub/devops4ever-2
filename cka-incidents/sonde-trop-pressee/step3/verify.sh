#!/bin/bash
ns=boutique; d=catalogue
[ "$(kubectl get deploy $d -n $ns -o jsonpath='{.spec.template.metadata.annotations.version}')" = "3" ] || exit 1
c='{.spec.template.spec.containers[0]'
kubectl get deploy $d -n $ns -o jsonpath="$c.command}" | grep -q "sleep 60" || exit 1
ft=$(kubectl get deploy $d -n $ns -o jsonpath="$c.startupProbe.failureThreshold}"); ft=${ft:-3}
ps=$(kubectl get deploy $d -n $ns -o jsonpath="$c.startupProbe.periodSeconds}"); ps=${ps:-10}
kubectl get deploy $d -n $ns -o jsonpath="$c.startupProbe.httpGet.port}" | grep -q . || exit 1
[ $(( ft * ps )) -ge 90 ] || exit 1
kubectl get deploy $d -n $ns -o jsonpath="$c.readinessProbe.httpGet.port}" | grep -q . || exit 1
kubectl rollout status deployment/$d -n $ns --timeout=20s &>/dev/null || exit 1
[ "$(kubectl get deploy $d -n $ns -o jsonpath='{.status.readyReplicas}')" = "2" ] || exit 1
exit 0
