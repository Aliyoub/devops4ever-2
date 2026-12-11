# Le kubelet qui répondait à tout le monde

*Scénario pratique de la série « Incidents en production » de [devops4ever.com](https://www.devops4ever.com/incidents/cks/le-kubelet-qui-repondait-a-tout-le-monde). Cas fictif, à reproduire dans un cluster jetable.*

Jeudi, 10 h. Un scan de sécurité interne signale que, sur le nœud `node01`, le port **10250** du kubelet répond à n'importe qui, sans identifiant. Ce nœud a été installé il y a longtemps, avec un script maison.

Votre mission :

1. vérifier ce que le kubelet accepte réellement ;
2. trouver d'où viennent ces réglages ;
3. refermer l'accès anonyme **sans casser** `kubectl logs` ;
4. corriger le droit trop large donné à l'outil de supervision.

> Attendez le message « L'incident est prêt » dans le terminal avant de commencer. Vous travaillez depuis `controlplane` ; `ssh node01` ouvre un terminal sur le nœud.
