#!/bin/bash
grep -qx 'support-temporaire' <(tr -d '[:space:]' < /root/binding-suspect.txt 2>/dev/null; echo)
