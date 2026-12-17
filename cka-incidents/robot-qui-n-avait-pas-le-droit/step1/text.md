`Forbidden` (HTTP 403) signifie que la requête est authentifiée, mais refusée par l'autorisation. Posez directement la question à l'API, avec l'identité exacte du robot. Un compte de service a pour nom d'utilisateur `system:serviceaccount:<namespace>:<nom>` :

```plain
kubectl auth can-i create deployments -n tarifs --as system:serviceaccount:outils:deployeur
```{{exec}}

```plain
kubectl auth can-i create deployments -n recette --as system:serviceaccount:outils:deployeur
```{{exec}}

**À faire :** écrivez la réponse obtenue pour `tarifs` dans `/root/tarifs.txt`, et celle pour `recette` dans `/root/recette.txt` (`yes` ou `no`).

<details><summary>Solution</summary>

```plain
echo no > /root/tarifs.txt; echo yes > /root/recette.txt
```{{exec}}

</details>
