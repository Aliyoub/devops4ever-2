#!/bin/bash
SA=system:serviceaccount:supervision:collecteur
[ "$(kubectl auth can-i get nodes --subresource=proxy --as=$SA)" = "no" ] || exit 1
[ "$(kubectl auth can-i get nodes --subresource=metrics --as=$SA)" = "yes" ] || exit 1
[ "$(kubectl auth can-i get nodes --subresource=stats --as=$SA)" = "yes" ] || exit 1
[ "$(kubectl auth can-i list nodes --as=$SA)" = "yes" ] || exit 1
exit 0
