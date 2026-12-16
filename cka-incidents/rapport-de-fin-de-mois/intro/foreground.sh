#!/bin/bash
echo "Préparation de l'incident en cours…"
while [ ! -f /tmp/setup-termine ]; do sleep 1; done
clear
echo "L'incident est prêt. Bonne enquête !"
