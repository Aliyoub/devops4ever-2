#!/bin/bash
t='{.spec.jobTemplate.spec.template.spec'
cj="kubectl get cronjob export-comptable -n compta -o jsonpath"
[ "$($cj="$t.initContainers[?(@.name==\"expediteur-journaux\")].restartPolicy}")" = "Always" ] || exit 1
$cj="$t.containers[*].name}" | grep -qw expediteur-journaux && exit 1
$cj="$t.containers[*].name}" | grep -qw export || exit 1
[ -n "$($cj='{.spec.jobTemplate.spec.activeDeadlineSeconds}')" ] || exit 1
exit 0
