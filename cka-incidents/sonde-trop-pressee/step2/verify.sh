#!/bin/bash
[ "$(kubectl get deploy catalogue -n boutique -o jsonpath='{.spec.template.metadata.annotations.version}')" = "2" ] || exit 1
kubectl rollout status deployment/catalogue -n boutique --timeout=30s &>/dev/null
