#!/bin/bash
grep -qE '(^|[[:space:]])(--previous|-p)([[:space:]]|$)' /root/option.txt 2>/dev/null
