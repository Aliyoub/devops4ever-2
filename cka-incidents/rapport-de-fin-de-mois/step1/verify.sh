#!/bin/bash
[ "$(tr -d '[:space:]' < /root/raison.txt 2>/dev/null)" = "OOMKilled" ] && [ "$(tr -d '[:space:]' < /root/code.txt 2>/dev/null)" = "137" ]
