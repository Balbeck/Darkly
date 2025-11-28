Exploration de la page recover et récupération du flag

1. Accès à la page de récupération

En se rendant sur l’URL :
http://localhost/?page=recover

on arrive sur un formulaire de "récupération" de mot de passe. L'email ne semble pas être modifiable par l’utilisateur.

2. Analyse du formulaire dans le navigateur

En utilisant l’outil "Inspecter l’élément" du navigateur sur le champ submit, on constate que :

- le champ possède un attribut value prédéfini
- le champ est censé être bloqué
- malgré cela, il reste possible de modifier manuellement sa valeur directement dans les elements du inspect element.

Cela révèle une mauvaise pratique : la confiance accordée au front-end pour "protéger" ou "figer" des données censées être sensibles ou contrôlées.

3. Modification de la valeur du champ mail

Depuis l’inspecteur :

1. Localiser l’input correspondant au champ mail.
2. Éditer son attribut value pour y mettre l’adresse ou la valeur souhaitée (par exemple, un mail spécifique ou une chaîne attendue par l’application).
3. Valider ensuite le formulaire avec cette nouvelle valeur.

4. Récupération du flag

Après avoir modifié la valeur du champ mail et soumis le formulaire, la page renvoie une réponse contenant le flag.  
Le flag obtenu est :

1D4855F7337C0C14B6F44946872C4EB33853F40B2D54393FBE94F49F1E19BBB0

5. Points clés retenus

- Ne jamais se fier au front-end pour faire respecter des règles de sécurité (readonly/disabled ne sont que des contraintes d’interface).
- Toutes les valeurs reçues depuis le client (y compris les champs supposés "bloqués") doivent être contrôlées et validées côté serveur.