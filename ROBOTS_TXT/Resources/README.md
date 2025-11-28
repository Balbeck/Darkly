Exploration de robots.txt, découverte de /whatever et accès à /admin

1. Lecture de robots.txt

En se rendant sur l’URL :
http://localhost/robots.txt

on obtient le contenu du fichier robots.txt du site, qui contient notamment des directives du type :

Disallow: /.hidden  
Disallow: /whatever

Comme pour /.hidden, ces directives indiquent simplement aux moteurs de recherche de ne pas indexer ces chemins.  
Elles ne protègent en rien l’accès à ces ressources pour un utilisateur qui les saisit directement dans son navigateur.

2. Accès au répertoire /whatever

En accédant manuellement à l’URL :

http://localhost/whatever/

on découvre un fichier sensible accessible publiquement :

- un fichier htpasswd contenant des informations d’authentification.

Le fait que ce type de fichier soit exposé dans un répertoire simplement "caché" par robots.txt est une grosse erreur de configuration.

3. Récupération du fichier htpasswd

Le fichier exposé contient une ligne de la forme :

root:437394baff5aa33daa618be47b75cb49

On y voit :

- un identifiant (root)
- un hash de mot de passe : 437394baff5aa33daa618be47b75cb49.

Ce hash peut être soumis à un outil de "cracking" de mots de passe (par dictionnaire, brute force, ou via un service en ligne) pour retrouver le mot de passe en clair.

4. Déchiffrement du mot de passe

En testant ou en cassant le hash (md5) 437394baff5aa33daa618be47b75cb49, on obtient le mot de passe en clair :

qwerty123@

On dispose donc maintenant d’identifiants valides :

- login : root
- mot de passe : qwerty123@

5. Connexion à /admin

Avec ces identifiants, il devient possible de se connecter à l’interface d’administration du site, à l’URL :

http://localhost/admin/

En saisissant :

- Username / Login : root
- Password : qwerty123@

on obtient alors le flag d19b4823e0d5600ceed56d5e896ef328d7a2b9e7ac7e80f4fcdb9b10bcb3e7ff

6. Points clés retenus

- robots.txt n’est pas un mécanisme de sécurité : tout chemin listé en Disallow peut être testé manuellement.
- Ne jamais exposer de fichiers sensibles (.htpasswd, backups, dumps…) dans des répertoires simplement "non indexés".
- Les mots de passe hashés ne sont pas une protection absolue : si le hash est récupérable par un attaquant, il peut tenter de le casser (surtout si le mot de passe est faible).
- L’accès à une interface d’administration ne doit jamais dépendre uniquement d’un "chemin caché" et d’identifiants faciles