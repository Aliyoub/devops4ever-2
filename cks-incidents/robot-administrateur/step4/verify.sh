#!/bin/bash
[ "$(kubectl get rolebinding alice-edit -n equipe-nouvelle -o jsonpath='{.roleRef.name}' 2>/dev/null)" = "edit" ] || exit 1
! kubectl get rolebinding alice-admin -n equipe-nouvelle &>/dev/null || exit 1
exit 0
