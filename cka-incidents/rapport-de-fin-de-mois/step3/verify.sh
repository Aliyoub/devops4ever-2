#!/bin/bash
toMi() { v=$1; case "$v" in *Gi) echo $(( ${v%Gi} * 1024 ));; *Mi) echo ${v%Mi};; *G) echo $(( ${v%G} * 1000 * 1000 * 1000 / 1048576 ));; *M) echo $(( ${v%M} * 1000 * 1000 / 1048576 ));; *) echo $(( ${v:-0} / 1048576 ));; esac; }
r=$(kubectl get deploy facturation -n compta -o jsonpath='{.spec.template.spec.containers[0].resources.requests.memory}')
l=$(kubectl get deploy facturation -n compta -o jsonpath='{.spec.template.spec.containers[0].resources.limits.memory}')
[ -n "$r" ] && [ -n "$l" ] || exit 1
[ "$(toMi $r)" -ge 320 ] && [ "$(toMi $l)" -ge 384 ] || exit 1
kubectl rollout status deployment/facturation -n compta --timeout=60s &>/dev/null || exit 1
pod=$(kubectl get pods -n compta -l app=facturation --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}')
[ -n "$pod" ] || exit 1
[ "$(kubectl get pod $pod -n compta -o jsonpath='{.status.containerStatuses[0].restartCount}')" = "0" ]
