#!/bin/bash
ns=compta
[ "$(kubectl get job export-rattrapage -n $ns -o jsonpath='{.status.succeeded}')" = "1" ] || exit 1
# aucun Job créé avec l'ancien modèle ne doit rester actif
for j in $(kubectl get jobs -n $ns -o name); do
  if kubectl get $j -n $ns -o jsonpath='{.spec.template.spec.containers[*].name}' | grep -qw expediteur-journaux; then
    [ -z "$(kubectl get $j -n $ns -o jsonpath='{.status.active}')" ] || exit 1
  fi
done
exit 0
