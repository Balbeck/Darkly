Too EASY Mate!

So for this one! We're using the same approach as for sending unauthorized files.
For fun, let's modify the request to send a new "grade" to see if we can give a score higher than 10!
(Firefox)

- Go to http://localhost:8080/index.php?page=survey
- Open the browser Inspector
- Enable the 'Persist logs' option
- Go to the Network tab
- On the page, assign a grade and the POST request appears!
- Right-click -> 'Edit and Resend'
- In the Body section, we only see our grade appear -> 'sujet=2&valeur=2'
- Change 'valeur=2' to ... 'valeur=70'
- 'Send'
- And for better visibility of the response -> 'Open in a new Tab' ;)

... Tadaaaaaa...!
-> The flag is 03a944b434d5baff05f46c4bede5792551a2595574bcafc9a6e25f67c382ccaa

-
- --> How to Patch or Prevent Parameter Tampering Vulnerabilities

1. Server-Side Validation
   Always validate and sanitize input on the server side.
   Reject values outside expected ranges (e.g., grades > 10).

2. Use Prepared Statements
   Avoid dynamic SQL queries; use prepared statements to prevent injection.

3. Implement CSRF Tokens
   Add CSRF tokens to forms to prevent unauthorized request modifications.

4. Rate Limiting
   Limit the number of requests a user can send in a given timeframe.

5. Input Sanitization
   Strip or encode special characters in user input to prevent script injection.

6. Logging and Monitoring
   Log all input modifications and monitor for suspicious activity.

7. Use HTTPS
   Ensure all communications are encrypted to prevent man-in-the-middle attacks.

8. Client-Side Controls Are Not Enough
   Never rely solely on client-side validation (e.g., JavaScript). Always validate server-side.

-

- - - - - - - - - - - - - - - - - - - - [ Fr ] - - - - - - - - - - - - - - - - - - - -

-

Too EASY Mate !

Alors celle-ci ! On part sur la même approche que pour l'envoi de fichiers non autorisés.
Pour s'amuser, on va modifier la requête d'envoi de nouveau "grade" pour voir si on peut mettre une note supérieure à 10 !
(Firefox)

- On va sur http://localhost:8080/index.php?page=survey
- Ouvrir l'Inspecteur du navigateur
- Activer l'option 'Persist logs'
- Onglet Network
- Sur la page, on attribue une note et la requête POST apparaît !
- Clic droit -> 'Edit and Resend'
- Dans la partie Body, on voit uniquement apparaître notre note -> 'sujet=2&valeur=2'
- On modifie la 'valeur=2' en ... 'valeur=70'
- 'Send'
- Et pour plus de visibilité sur la réponse -> 'Open in a new Tab' ;)

... Tadaaaaaa ... !
-> The flag is 03a944b434d5baff05f46c4bede5792551a2595574bcafc9a6e25f67c382ccaa

-
- --> Comment Corriger ou Éviter ces Erreurs de Manipulation de Paramètres

1. Validation Côté Serveur
   Toujours valider et nettoyer les entrées côté serveur.
   Rejeter les valeurs en dehors des plages attendues (ex. : notes > 10).

2. Utiliser des Requêtes Préparées
   Éviter les requêtes SQL dynamiques ; utiliser des requêtes préparées pour éviter les injections.

3. Implémenter des Tokens CSRF
   Ajouter des tokens CSRF aux formulaires pour empêcher les modifications non autorisées.

4. Limitation de Débit
   Limiter le nombre de requêtes qu’un utilisateur peut envoyer dans un laps de temps donné.

5. Nettoyage des Entrées
   Supprimer ou encoder les caractères spéciaux dans les entrées utilisateur pour éviter les injections de script.

6. Journalisation et Surveillance (Logs et Alertes)
   Journaliser toutes les modifications d’entrée et surveiller les activités suspectes.

7. Utiliser HTTPS
   S’assurer que toutes les communications sont chiffrées pour éviter les attaques de type "man-in-the-middle".

8. Les Contrôles Côté Client Ne Suffisent Pas
   Ne jamais se fier uniquement à la validation côté client (ex. : JavaScript). Toujours valider côté serveur.
