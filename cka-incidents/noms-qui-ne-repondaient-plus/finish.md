# Incident résolu

Vous avez :

- suivi la démarche officielle : test `nslookup`, lecture de `/etc/resolv.conf`, Pods DNS, Service et endpoints ;
- trouvé la cause : le Deployment `coredns` réglé sur zéro réplica ;
- neutralisé la tâche planifiée qui le remettait à zéro, sans la supprimer ;
- rétabli CoreDNS et prouvé que les noms répondent.

**À retenir**

- Le DNS du cluster est assuré par CoreDNS : Pods étiquetés `k8s-app=kube-dns`, Service `kube-dns`.
- La démarche officielle : `nslookup` depuis un Pod de test, `/etc/resolv.conf`, Pods DNS et leurs journaux, Service et endpoints.
- Un Service sans endpoints ne mène nulle part, y compris `kube-dns`.
- Quand tout tombe en même temps, cherchez la dépendance commune avant d'examiner chaque application.
- Neutralisez la cause avant de réparer l'effet : sinon, l'incident revient.

Écoutez l'épisode audio, avec sa fiche et ses sources officielles, sur [devops4ever.com](https://www.devops4ever.com/incidents/cka/les-noms-qui-ne-repondaient-plus).
