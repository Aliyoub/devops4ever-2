#!/bin/bash
ip=$(kubectl get svc kube-dns -n kube-system -o jsonpath='{.spec.clusterIP}')
[ -n "$ip" ] && [ "$(tr -d '[:space:]' < /root/nameserver.txt 2>/dev/null)" = "$ip" ]
