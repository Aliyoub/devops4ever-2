#!/bin/bash
[ "$(tr -d '[:space:]' < /root/source-parametres.txt 2>/dev/null)" = "/etc/default/kubelet" ]
