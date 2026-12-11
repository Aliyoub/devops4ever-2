#!/bin/bash
[ "$(curl -sk -o /dev/null -w '%{http_code}' --max-time 5 https://node01:10250/pods)" = "401" ] || exit 1
curl -s --max-time 3 http://node01:10255/pods &>/dev/null && exit 1
kubectl logs -n calcul moteur-calcul --tail=1 --request-timeout=10s &>/dev/null || exit 1
exit 0
