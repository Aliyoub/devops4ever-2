#!/bin/bash
[ "$(tr -d '[:space:]' < /root/tarifs.txt 2>/dev/null)" = "no" ] && [ "$(tr -d '[:space:]' < /root/recette.txt 2>/dev/null)" = "yes" ]
