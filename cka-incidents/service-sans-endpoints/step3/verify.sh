#!/bin/bash
kubectl delete pod verif-sc -n livraison --ignore-not-found --wait=true &>/dev/null
kubectl run verif-sc -n livraison --rm -i --restart=Never --image=busybox:1.36 -- wget -qO- -T 5 http://suivi-colis 2>/dev/null | grep -q "Welcome to nginx"
