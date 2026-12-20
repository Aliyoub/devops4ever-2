#!/bin/bash
[ "$(tr -d '[:space:]' < /root/quota.txt 2>/dev/null)" = "quota-catalogue" ]
