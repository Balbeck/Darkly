Exploitation du paramètre src sur la page media et récupération du flag

1. Accès à la page media

En se rendant sur l’URL :

http://localhost/?page=media  

on arrive sur une page qui charge un contenu externe via un paramètre src.  
Ce paramètre est directement réutilisé pour afficher un média (image / iframe / etc.) sans aucun filtrage.

2. Utilisation d’une URL data:

Le paramètre src accepte une URL de type data:.  
On peut donc fournir directement du contenu HTML encodé en base64, par exemple :

http://localhost/?page=media&src=data:text/html;base64,PHNjcmlwdD5hbGVydDwvYWxlcnQ+

Dans cette URL :

- data:text/html;base64, indique qu’il s’agit de HTML encodé en base64
- PHNjcmlwdD5hbGVydDwvYWxlcnQ+ est la chaîne encodée.

3. Contenu injecté

En décodant la partie base64 :

PHNjcmlwdD5hbGVydDwvYWxlcnQ+

on obtient <script>alert</script>

Ce code est alors interprété par le navigateur car l’application l’intègre tel quel dans la page.

4. Affichage du flag

En appelant l’URL :

http://localhost/?page=media&src=data:text/html;base64,PHNjcmlwdD5hbGVydDwvYWxlcnQ+

la page exécute le code injecté et, dans le contexte du projet, affiche :

THE FLAG IS : 928D819FC19405AE09921A2B71227BD9ABA106F9D2D37AC412E9E5A750F1506D

5. Nom et nature de la vulnérabilité

Cette faille correspond à une XSS (Cross-Site Scripting) via URL data: / injection HTML :

- Le paramètre src est entièrement contrôlé par l’utilisateur.
- L’application n’effectue aucun filtrage ou échappement avant d’intégrer ce contenu dans la page.
- L’attaquant peut ainsi injecter et exécuter du JavaScript arbitraire.

6. Points clés retenus

- Ne jamais faire confiance à un paramètre permettant de charger du contenu externe (src, href, url, etc.) sans le valider.
- Filtrer / restreindre les schémas d’URL autorisés (interdire data:, javascript:, etc. si non nécessaires).
- Toujours échapper ou nettoyer les contenus issus de l’utilisateur avant de les