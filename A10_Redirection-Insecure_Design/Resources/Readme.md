This one, a big stroke of luck and thanks Mistral!
Passing over the redirect URLs to Facebook, Instagram, Twitter, we notice that these are parameters that are sent to the back-end and not a proper redirect!
So we will examine the request (GET).

After asking Mistral to list all possible attacks on redirects,
one of the suggestions was to try to obtain a GET on a redirect to the file system by modifying the request:

- http://localhost:8080/index.php?page=redirect&site=file:///etc/passwd

(Firefox)

- We go to http://localhost:8080/index.php
- Open the browser Inspector
- Enable the 'Persist logs' option
- Network tab
- On the page, click the Facebook icon and the GET request appears!
  -> http://localhost:8080/index.php?page=redirect&site=facebook
- Right click -> 'Edit and Resend'
- We replace the URL with -> http://localhost:8080/index.php?page=redirect&site=file:///etc/passwd
- 'Send'
- To see the result of the redirect -> 'Open in new Tab' ;)

Et Voila !
-> Good Job Here is the flag : b9e775a0291fed784a2d9680fcfad7edd6b8cdf87648da647aaf4bba288bcab3

-
- --> How to Patch or Prevent Open Redirect Vulnerabilities

1. Avoid User-Controlled Redirects
   Never use user-supplied input (e.g., site=facebook) directly in redirect URLs.
   Use a whitelist of allowed domains/paths.

2. Validate and Sanitize Input
   Check redirect targets against a predefined list of safe URLs.
   Reject any input containing file://, javascript:, or other dangerous schemes.

3. Use Relative Paths
   Redirect to relative paths (e.g., /login) instead of absolute URLs.

4. Implement CSRF Protection
   Add CSRF tokens to forms and links to prevent unauthorized redirects.

5. Log and Monitor Redirects
   Log all redirect attempts and monitor for suspicious patterns.

6. Use Server-Side Controls
   Handle redirects server-side to prevent client-side tampering.

7. Set Secure Headers
   Use Content-Security-Policy (CSP) to restrict redirect behavior.

-

- - - - - - - - - - - - - - - - - - - - [ Fr ] - - - - - - - - - - - - - - - - - - - -

-

Celle-ci, un gros coup de chance et merci Mistral !
En passant sur les URL de redirection vers Facebook, Instagram, Twitter, on remarque que ce sont des paramètres qui sont envoyés au back-end et non pas une redirection propre !
On va donc examiner la requête (GET).

Après avoir demandé à Mistral de me lister l'ensemble des attaques possibles sur les redirections, une de ces propositions fut de tenter d'obtenir un GET sur une redirection vers le file system en modifiant la requête :

- http://localhost:8080/index.php?page=redirect&site=file:///etc/passwd

(Firefox)

- On va sur http://localhost:8080/index.php
- Ouvrir l'Inspecteur du navigateur
- Activer l'option 'Persist logs'
- Onglet Network
- Sur la page, cliquer sur le pictogramme Facebook et la requête GET apparaît !
  -> http://localhost:8080/index.php?page=redirect&site=facebook
- Click droit -> 'Edit and Resend'
- On remplace l'URL par -> http://localhost:8080/index.php?page=redirect&site=file:///etc/passwd
- 'Send'
- Pour voir le résultat de la redirection -> 'Open in new Tab' ;)

Et Voila !
-> Good Job Here is the flag : b9e775a0291fed784a2d9680fcfad7edd6b8cdf87648da647aaf4bba288bcab3

-
- --> Comment Corriger ou Éviter les Vulnérabilités de Redirection Ouverte

1. Éviter les Redirections Contrôlées par l'Utilisateur
   Ne jamais utiliser directement les entrées fournies par l'utilisateur (ex. : site=facebook) dans les URLs de redirection.
   Utiliser une liste blanche de domaines/chemins autorisés.

2. Valider et Nettoyer les Entrées
   Vérifier les cibles de redirection par rapport à une liste prédéfinie d'URLs sûres.
   Rejeter toute entrée contenant file://, javascript:, ou d'autres schémas dangereux.

3. Utiliser des Chemins Relatifs
   Rediriger vers des chemins relatifs (ex. : /login) plutôt que des URLs absolues.

4. Implémenter une Protection CSRF
   Ajouter des jetons CSRF aux formulaires et liens pour empêcher les redirections non autorisées.

5. Journaliser et Surveiller les Redirections
   Journaliser toutes les tentatives de redirection et surveiller les schémas suspects.

6. Utiliser des Contrôles Côté Serveur
   Gérer les redirections côté serveur pour éviter les manipulations côté client.

7. Configurer des En-Têtes Sécurisés
   Utiliser la Content-Security-Policy (CSP) pour restreindre le comportement des redirections.
