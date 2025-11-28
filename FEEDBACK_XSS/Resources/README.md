Exploration du formulaire de feedback et récupération du flag

1. Accès au formulaire de feedback

En se rendant sur l’URL :
http://localhost/?page=feedback  

on arrive sur un formulaire de "Feedback" contenant deux champs obligatoires :

- Name (txtName)
- Message (mtxtMessage)

2. Validation côté client uniquement

Dans le code source de la page, on trouve un script JavaScript qui valide le formulaire :

- la fonction validate_required vérifie uniquement que les champs ne sont pas vides
- la fonction validate_form appelle cette vérification sur txtName et mtxMessage
- aucune autre vérification ou filtrage du contenu n’est effectué côté client.

Côté serveur, le message envoyé est ensuite réinjecté dans la page de manière non échappée, ce qui permet d’afficher tel quel ce que l’utilisateur a saisi.

3. Absence de filtrage du contenu

Les seules contraintes sur les champs sont :

- qu’ils ne soient pas vides
- une longueur maximale (maxlength) imposée côté client.

Aucun contrôle n’est réalisé sur le type de contenu (pas de filtrage de balises HTML, de mots-clés comme script, etc.).  
Il est donc possible de soumettre des valeurs contenant du code ou des mots spécifiques sans qu’ils soient bloqués.

4. Déclenchement de l’affichage du flag

En remplissant le formulaire avec un contenu non vide dans les champs, par exemple en mettant dans le message un terme comme :

- script
- ou alert

et en validant, la page de retour affiche alors :

The flag is : 0fbb54bbf7d099713ca4be297e1bc7da0173d8b3c21c1811b916a3a86652724e

5. Nom de la vulnérabilité

La faille illustrée ici correspond à une absence de filtrage/échappement des entrées utilisateur qui sont réinjectées dans la page, typique d’une vulnérabilité de type :

- XSS (Cross-Site Scripting), plus précisément Stored XSS / Reflected XSS selon l’implémentation.

Dans le contexte du projet, elle est utilisée de manière simplifiée : le simple fait de saisir certains contenus dans le message suffit à déclencher l’affichage du flag.

6. Points clés retenus

- Ne jamais se fier uniquement à la validation côté client (JavaScript) : elle est facilement contournable.
- Toutes les entrées utilisateur doivent être validées et échappées côté serveur avant d’être réaffichées.
- Les formulaires de type "guestbook" / "feedback" sont des cibles fréquentes pour les attaques