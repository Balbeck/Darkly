We will attempt to brute-force the 'admin' password using a list of common passwords.

First, we will analyze the HTML response to identify a pattern in the error message by sending a request:

- curl -v "http://localhost:8080/index.php?page=signin&username=admin&password=admin&Login=Login#"

We observed the following in the response: <img src="images/WrongAnswer.gif"

Using this information, we will write a Python script.

We tested the script with the list of most common passwords from Wikipedia:
https://en.wikipedia.org/wiki/List_of_the_most_common_passwords
And Bingo ... !

[+] Success! Username: admin, Password: shadow

-> The flag is : b3a6e43ddf8b4bbb4125e5e7d23040433827759d4de1c04ea63907479a80a6b2

-
- --> How to Patch or Prevent Brute-Force Attacks:

1. Rate Limiting
   Implement login attempt limits (e.g., 3–5 attempts per IP).
   Use temporary lockouts after repeated failures.

2. CAPTCHA
   Add CAPTCHA after a few failed attempts.

3. Strong Password Policies
   Enforce complex passwords (length, special characters, etc.).
   Block common passwords (e.g., "admin," "password123").

4. Multi-Factor Authentication (MFA)
   Require a second factor (SMS, app, or hardware token).

5. Secure Error Messages
   Avoid revealing whether a username exists.
   Use generic error messages (e.g., "Invalid credentials").

6. Web Application Firewall (WAF)
   Deploy a WAF to detect and block brute-force attempts.

7. Logging and Monitoring
   Log failed attempts and alert admins on suspicious activity.

-

- - - - - - - - - - - - - - - - - - - - [ Fr ] - - - - - - - - - - - - - - - - - - - -

-

Nous allons tenter de deviner le mot de passe de l'utilisateur 'admin' en utilisant une liste de mots de passe courants (attaque par force brute).

D'abord, nous analyserons la réponse HTML pour identifier un motif dans le message d'erreur en envoyant une requête :

- curl -v "http://localhost:8080/index.php?page=signin&username=admin&password=admin&Login=Login#"

Nous avons remarqué la présence de : <img src="images/WrongAnswer.gif">

Avec ces informations, nous écrirons un script en Python.
Nous avons testé le script avec la liste des mots de passe les plus courants de Wikipédia.

- https://en.wikipedia.org/wiki/List_of_the_most_common_passwords

And Bingo ... !

[+] Success! Username: admin, Password: shadow

-> The flag is : b3a6e43ddf8b4bbb4125e5e7d23040433827759d4de1c04ea63907479a80a6b2

-
- --> Comment Corriger ou Éviter ces Erreurs

1. Limitation des Tentatives
   Limiter le nombre de tentatives de connexion (ex. : 3–5 par IP).
   Bloquer temporairement après plusieurs échecs.

2. CAPTCHA
   Ajouter un CAPTCHA après quelques échecs.

3. Politique de Mots de Passe Robustes
   Imposer des mots de passe complexes (longueur, caractères spéciaux, etc.).
   Bloquer les mots de passe courants (ex. : "admin," "motdepasse123").

4. Authentification Multi-Facteurs (MFA)
   Exiger un second facteur (SMS, application, ou clé physique).

5. Messages d’Erreur Sécurisés
   Ne pas révéler si un nom d’utilisateur existe.
   Utiliser des messages génériques (ex. : "Identifiants invalides").

6. Pare-feu Applicatif (WAF)
   Déployer un WAF pour détecter et bloquer les attaques par force brute.

7. Journalisation et Surveillance (Logs / Alertes)
   Enregistrer les tentatives échouées et alerter en cas d’activité suspecte.
