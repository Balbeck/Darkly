Cookies:
Name: I_am_admin
Value: 68934a3e9455fa72420237eb05902327 (false)

To decode it, use a tool like:

- https://md5.gromweb.com/

Convert false to true:
b326b5062b2f0e69046810717534cb09 (true)

Refresh the page, and... tada!
We get the flag!

-
- --> How to Patch or Prevent Cookie Manipulation Vulnerabilities

1. Use Secure and HttpOnly Flags
   Set Secure to ensure cookies are only sent over HTTPS.
   Set HttpOnly to prevent JavaScript access.

2. Sign or Encrypt Cookies
   Use cryptographic signatures (e.g., HMAC) to validate cookie integrity.
   Encrypt sensitive cookie values.

3. Implement Strict Validation
   Validate cookie values server-side before processing.
   Reject unexpected or malformed values.

4. Use Short-Lived Sessions
   Set short expiration times for sensitive cookies.
   Regenerate session IDs after login.

5. Adopt Framework Protections
   Use frameworks (e.g., Django, Flask, Express) with built-in CSRF and session security.

6. Monitor and Log
   Log cookie changes and alert on suspicious activity.

-

- - - - - - - - - - - - - - - - - - - - [ Fr ] - - - - - - - - - - - - - - - - - - - -

-

Cookies:
Nom : I_am_admin
Valeur : 68934a3e9455fa72420237eb05902327 (correspond à false)

Pour le décoder, utiliser un outil comme:

- https://md5.gromweb.com/

Convertir false en true :
b326b5062b2f0e69046810717534cb09 (correspond à true)

Rafraîchir la page, et... tada !
On obtient le flag !

-
- --> Comment Corriger ou Éviter ces Erreurs de Manipulation de Cookies

1. Utiliser les Flags Secure et HttpOnly
   Secure : garantir que les cookies sont envoyés uniquement en HTTPS.
   HttpOnly : empêcher l’accès via JavaScript.

2. Signer ou Chiffrer les Cookies
   Utiliser des signatures cryptographiques (ex. : HMAC) pour valider l’intégrité.
   Chiffrer les valeurs sensibles des cookies.

3. Valider Strictement les Valeurs
   Valider les valeurs des cookies côté serveur avant traitement.
   Rejeter les valeurs inattendues ou malformées.

4. Utiliser des Sessions Courtes
   Définir des durées d’expiration courtes pour les cookies sensibles.
   Régénérer les IDs de session après la connexion.

5. Adopter les Protections des Frameworks
   Utiliser des frameworks (ex. : Django, Flask, Express) avec des protections intégrées contre la CSRF et la sécurité des sessions.

6. Surveiller et Journaliser (Logs / Alertes)
   Journaliser les modifications de cookies et alerter en cas d’activité suspecte.
