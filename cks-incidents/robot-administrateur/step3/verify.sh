#!/bin/bash
SA=system:serviceaccount:onboarding:robot-equipes
kubectl get clusterrolebinding robot-equipes &>/dev/null || exit 1
# Plus aucun joker dans le rôle
kubectl get clusterrole robot-equipes -o jsonpath='{.rules[*].verbs}{.rules[*].resources}{.rules[*].apiGroups}' | grep -q '\*' && exit 1
[ "$(kubectl auth can-i bind clusterroles/cluster-admin --as=$SA)" = "no" ] || exit 1
[ "$(kubectl auth can-i bind clusterroles/admin --as=$SA)" = "no" ] || exit 1
[ "$(kubectl auth can-i escalate clusterroles --as=$SA)" = "no" ] || exit 1
[ "$(kubectl auth can-i create clusterrolebindings --as=$SA)" = "no" ] || exit 1
[ "$(kubectl auth can-i create rolebindings -n equipe-nouvelle --as=$SA)" = "yes" ] || exit 1
[ "$(kubectl auth can-i bind clusterroles/edit --as=$SA)" = "yes" ] || exit 1
[ "$(kubectl auth can-i bind clusterroles/view --as=$SA)" = "yes" ] || exit 1
exit 0
