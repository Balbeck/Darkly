Exploration du paramètre page, lecture de /etc/passwd et récupération du flag

1. Paramètre page vulnérable

Sur le site, certaines pages sont chargées via un paramètre dans l’URL, par exemple :

http://localhost/?page=home  
http://localhost/?page=contact

Le serveur inclut directement le fichier demandé via ce paramètre page sans vérifier correctement ce qui est passé en entrée.

2. Tests

En modifiant manuellement le paramètre page dans l’URL, il est possible de remonter dans l’arborescence du système de fichiers avec des séquences de type ../

En répétant cette séquence, on peut tenter de sortir du répertoire web, par exemple :

http://localhost/?page=../../../../../../../../etc/passwd

Le serveur ne filtre pas ces caractères et essaie d’ouvrir le fichier demandé.

3. Accès au fichier /etc/passwd

Avec une URL de ce type :

http://localhost/?page=../../../../../../../../etc/passwd

l’application finit par inclure et afficher le contenu du fichier système /etc/passwd.  
Dans le contexte du projet, au lieu d’afficher simplement le fichier dans la page, une boîte de dialogue (alert JavaScript) apparaît avec le message :

Congratulations!! The flag is :  
b12c4b2cb8094750ae121a676269aa9e2872d07c06e429d25a63196ec1c8c1d0

4. Nom et nature de la vulnérabilité

Cette faille correspond à une Directory Traversal / Local File Inclusion (LFI) :

- Directory Traversal car on utilise ../ pour remonter dans les dossiers du serveur.
- Local File Inclusion car l’application inclut un fichier local arbitraire indiqué par l’utilisateur.

5. Points clés retenus

- Ne jamais utiliser directement un paramètre utilisateur pour construire un chemin de fichier sans validation stricte.
- Il faut filtrer / normaliser les chemins (../, ./, caractères spéciaux) ou utiliser une liste blanche de fichiers autorisés.