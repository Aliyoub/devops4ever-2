#!/bin/bash
[ "$(tr -d '[:space:]' < /root/raison.txt 2>/dev/null)" = "FailedScheduling" ]
