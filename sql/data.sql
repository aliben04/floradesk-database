INSERT INTO categories(name_) 
VALUES
("Plante d'intérieur"),
("Succulente"),
("Aromatique"),
("Plante ornementale"),
("Arbre fruitier");

INSERT INTO plante (nom, prix_vente, stock, category_id)
VALUES
('Rose', 25.00, 50, 2),
('Jasmin', 30.00, 35, 2),
('Orchidée', 85.00, 12, 2),
('Lavande', 40.00, 25, 3),
('Menthe', 15.00, 80, 3),
('Basilic', 18.00, 60, 3),
('Aloe Vera', 35.00, 40, 1),
('Cactus', 45.00, 20, 1),
('Echeveria', 50.00, 15, 1),
('Citronnier', 120.00, 10, 5),
('Oranger', 150.00, 8, 5),
('Pommier', 180.00, 6, 5),
('Romarin', 22.00, 45, 3),
('Thym', 20.00, 55, 3),
('Ficus', 65.00, 18, 2),
('Monstera', 95.00, 14, 2),
('Sansevieria', 55.00, 22, 2),
('Pothos', 28.00, 30, 2),
('Agave', 70.00, 9, 1),
('Menthe poivrée', 17.00, 65, 3);

INSERT INTO fournisseur (nom, ville)
VALUES
('Pépinière Atlas', 'Safi'),
('Green Garden', 'Casablanca'),
('Flora Maroc', 'Marrakech'),
('Jardin du Sud', 'Agadir');

INSERT INTO plante_fournisseur (prix_achat, fournisseur_id, plante_id)
VALUES
(15.00, 1, 1),
(20.00, 1, 2),
(55.00, 2, 3),
(25.00, 2, 4),
(10.00, 3, 5),
(12.00, 3, 6),
(80.00, 4, 7),
(35.00, 4, 8),
(90.00, 1, 9),
(100.00, 2, 10);

INSERT INTO client (nom, ville, email)
VALUES
('Ali Ben', 'Safi', 'ali@gmail.com'),
('Sara Amrani', 'Casablanca', 'sara@gmail.com'),
('Youssef Karim', 'Marrakech', 'youssef@gmail.com'),
('Salma Idrissi', 'Agadir', 'salma@gmail.com'),
('Omar Hassan', 'Rabat', 'omar@gmail.com'),
('Nour Alaoui', 'Safi', 'nour@gmail.com'),
('Mehdi Fassi', 'Tanger', 'mehdi@gmail.com'),
('Imane Zahra', 'El Jadida', 'imane@gmail.com');

INSERT INTO commande (date_commande, statut, client_id)
VALUES
('2026-12-01', 'En attente', 1),
('2026-12-02', 'Validée', 2),
('2026-12-03', 'Livrée', 3),
('2026-12-04', 'En attente', 4),
('2026-12-05', 'Validée', 5),
('2026-12-06', 'Livrée', 6),
('2026-12-07', 'En attente', 7),
('2026-12-08', 'Validée', 8),
('2026-12-09', 'Livrée', 1),
('2026-12-10', 'En attente', 3);

INSERT INTO ligne_commande (id_plante, id_commande, quantite, prix_unitaire)
VALUES
(1, 1, 2, 25.00),
(2, 1, 3, 30.00),
(3, 2, 1, 85.00),
(4, 2, 2, 40.00),
(5, 3, 5, 15.00),
(6, 4, 3, 18.00),
(7, 5, 2, 35.00),
(8, 6, 1, 45.00),
(9, 7, 2, 50.00),
(10, 8, 1, 120.00),
(11, 9, 2, 150.00),
(12, 10, 1, 180.00),
(13, 3, 4, 22.00),
(14, 5, 3, 20.00),
(15, 8, 2, 65.00);


