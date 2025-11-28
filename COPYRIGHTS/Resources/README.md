Exploitation des en-têtes HTTP (Referer et User-Agent) sur la page copyrights

1. Accès à la page copyrights

En ouvrant la page de copyrights via l’URL :

http://localhost/?page=b7e44c7a40c5f80139f0a50f3650fb2bd8d00b0d24667c4c2ca32c88e13b758f  

on ne voit une explication des Diomédéidés.  
En affichant le code source de la page, on découvre cependant deux commentaires HTML :

<!--
You must come from : "https://www.nsa.gov/".
-->
<!--
...
Let's use this browser : "ft_bornToSec". It will help you a lot.
-->

Ils indiquent que la page attend :

- un Referer égal à https://www.nsa.gov/
- un User-Agent égal à ft_bornToSec.

L’application se base donc uniquement sur ces en-têtes HTTP pour "autoriser" l’accès au contenu protégé.

2. Modification des en-têtes HTTP avec curl

Les en-têtes HTTP sont côté client et peuvent être modifiés librement.  
On peut donc les forger avec curl :

curl -A 'ft_bornToSec' \
     -e 'https://www.nsa.gov/' \
     'http://localhost/?page=b7e44c7a40c5f80139f0a50f3650fb2bd8d00b0d24667c4c2ca32c88e13b758f'

- -A 'ft_bornToSec' définit l’en-tête User-Agent.
- -e 'https://www.nsa.gov/' définit l’en-tête Referer.

La requête respecte alors exactement les conditions attendues par la page.

3. Récupération du flag

Avec ces en-têtes correctement forgés, le serveur considère que l’on vient du bon site et que l’on utilise le "bon navigateur".  
Il renvoie alors la réponse contenant le flag (affiché directement dans le corps HTML).

4. Nom et nature de la vulnérabilité

Cette faille repose sur une confiance abusive dans les en-têtes HTTP côté client :

- l’application utilise Referer et User-Agent comme mécanisme de contrôle d’accès
- ces valeurs sont pourtant triviales à modifier avec un proxy, un plugin navigateur ou un outil en ligne de commande comme curl.

On parle de :

- bypass d’authentification / logique applicative basée sur des en-têtes non fiables.

5. Points clés retenus

- Referer et User-Agent ne doivent jamais être utilisés pour sécuriser une ressource : ils sont entièrement contrôlables par l’utilisateur.
- Tout mécanisme de contrôle d’accès doit reposer sur des éléments robustes (session, jetons, authentification réelle), jamais sur des métadonnées HTTP facilement falsifiables.