
#La liste des plantes avec le nom de leur catégorie, triée par nom.
select plante.nom,categories.name_ from plante inner join categories on categories.id=plante.category_id;
select * from plante where stock >= seuil_alerte;

/*
**La liste des plantes avec le nom de leur catégorie, triée par nom.
Le nombre de plantes par catégorie, catégories vides comprises.
La valeur du stock (prix × stock) par catégorie.
Les plantes jamais commandées.
Les clients qui n'ont jamais commandé.
Le détail d'une commande : plantes, quantités, sous-totaux.
Le total de chaque commande.
Le chiffre d'affaires par ville (commandes livrées seulement).
Les 3 plantes les plus vendues, en quantité.
Le fournisseur le moins cher pour chaque plante.
La marge de chaque plante (prix de vente moins le plus petit prix d'achat).
Le client qui a dépensé le plus.
Une vue vstockcritique.
Un INSERT, un UPDATE et un DELETE.
*/

