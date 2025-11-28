Exploration de .hidden et récupération du flag

1. Découverte de .hidden via robots.txt

En inspectant le fichier robots.txt du site, on trouve la directive suivante :
Disallow: /.hidden

Cela indique aux robots des moteurs de recherche de ne pas indexer le répertoire .hidden, mais n’empêche pas un utilisateur d’y accéder. C’est une mauvaise pratique de sécurité : robots.txt ne doit jamais être utilisé pour protéger des ressources sensibles.

En accédant manuellement à l’URL :
http://localhost/.hidden/

on obtient un index de répertoire listant de nombreux sous‑dossiers aux noms aléatoires, ainsi qu’un premier fichier README. Chacuns de ces sous dossiers contiennent egalement des fichiers README.
La difficulté du projet vient donc du nombre de dossiers imbriqués, rendant une exploration manuelle peu réaliste.

3. Automatisation de la lecture des README

Pour parcourir automatiquement tout l’arbre de .hidden, un script récursif a été mis en place.  
L’idée :

1. Partir de http://localhost/.hidden/.
2. Lister tous les liens vers des sous‑dossiers.
3. À chaque niveau :
   - Tester l’existence d’un fichier README.
   - Si trouvé, en récupérer le contenu et vérifier s’il contient le mot 'flag'.
4. Descendre récursivement dans chaque sous‑dossier jusqu’à trouver le bon README.

Ce script :

- parcourt récursivement tous les dossiers de .hidden.
- détecte les fichiers README.
- arrête dès qu’un README contenant le mot flag est trouvé.

4. README contenant le flag

L’exécution du script permet de localiser le bon fichier :

[✔] Trouvé README à http://localhost/.hidden/whtccjokayshttvxycsvykxcfm/igeemtxnvexvxezqwntmzjltkt/lmpanswobhwcozdqixbowvbrhw/README
Hey, here is your flag : d5eec3ec36cf80dce44a896f961c1831a05526ec215693c8f2c39543497d4466

Le flag à soumettre est donc :
d5eec3ec36cf80dce44a896f961c1831a05526ec215693c8f2c39543497d4466

5. Points clés retenus

- robots.txt ne doit jamais être considéré comme un mécanisme de sécurité.
- Un répertoire “caché” mais accessible (/.hidden/) peut être facilement découvert et exploré.