#!/bin/bash
! kubectl get clusterrolebinding support-temporaire &>/dev/null || exit 1
! kubectl get secret robot-equipes-token -n onboarding &>/dev/null || exit 1
exit 0
