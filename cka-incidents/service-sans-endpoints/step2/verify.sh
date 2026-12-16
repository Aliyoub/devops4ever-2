#!/bin/bash
sel=$(kubectl get service suivi-colis -n livraison -o jsonpath='{.spec.selector}')
[ "$sel" = '{"application":"suivi-colis"}' ] || exit 1
n=$(kubectl get endpointslices -n livraison -l kubernetes.io/service-name=suivi-colis -o jsonpath='{range .items[*].endpoints[*]}{.addresses[0]}{"\n"}{end}' | grep -c .)
[ "$n" -ge 3 ]
