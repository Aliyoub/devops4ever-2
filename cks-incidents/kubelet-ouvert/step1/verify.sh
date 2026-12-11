#!/bin/bash
[ "$(tr -d '[:space:]' < /root/code-http.txt 2>/dev/null)" = "200" ]
