#!/bin/bash
# Prépare l'incident : le RoleBinding de tarifs désigne tarifs:deployeur au lieu de outils:deployeur.
set -x
until kubectl get nodes &>/dev/null; do sleep 2; done
kubectl create namespace outils
kubectl create namespace recette
kubectl create namespace tarifs
kubectl create serviceaccount deployeur -n outils
kubectl create rolebinding deploiement -n recette --clusterrole=edit --serviceaccount=outils:deployeur
kubectl create rolebinding deploiement -n tarifs --clusterrole=edit --serviceaccount=tarifs:deployeur
touch /tmp/setup-termine
