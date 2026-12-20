#!/bin/bash
[ "$(tr -d '[:space:]' < /root/coupable.txt 2>/dev/null)" = "expediteur-journaux" ]
