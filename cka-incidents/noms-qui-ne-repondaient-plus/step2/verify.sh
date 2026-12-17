#!/bin/bash
[ "$(tr -d '[:space:]' < /root/replicas.txt 2>/dev/null)" = "0" ]
