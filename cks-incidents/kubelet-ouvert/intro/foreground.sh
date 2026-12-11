echo "Préparation de l'incident en cours (node01 redémarre son kubelet)…"
while [ ! -f /tmp/setup-termine ]; do sleep 1; done
clear
echo "L'incident est prêt. Bonne enquête !"
