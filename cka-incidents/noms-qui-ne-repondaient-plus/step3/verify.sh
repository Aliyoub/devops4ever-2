#!/bin/bash
[ "$(kubectl get cronjob economies-composants -n plateforme -o jsonpath='{.spec.suspend}')" = "true" ]
