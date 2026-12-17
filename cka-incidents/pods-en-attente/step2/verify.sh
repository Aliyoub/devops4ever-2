#!/bin/bash
[ "$(tr -d '[:space:]' < /root/taint.txt 2>/dev/null)" = "node-role.kubernetes.io/control-plane" ]
