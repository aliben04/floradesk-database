CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name_ VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS plante (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL UNIQUE,
    prix_vente DECIMAL(10,2) NOT NULL check (prix_vente > 0),
    stock INT DEFAULT 10 CHECK (stock  categories(id) on delete no action
);

CREATE TABLE IF NOT EXISTS fournisseur (>= 0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) references
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    ville VARCHAR(255) DEFAULT 'Safi'
);

CREATE TABLE IF NOT EXISTS plante_fournisseur (
    prix_achat DECIMAL(10,2) NOT NULL,
    fournisseur_id INT NOT NULL,
    plante_id INT NOT NULL,
    PRIMARY KEY (fournisseur_id, plante_id),
    FOREIGN KEY (fournisseur_id) REFERENCES fournisseur(id) on delete cascade,
    FOREIGN KEY (plante_id) REFERENCES plante(id) on delete cascade
);

CREATE TABLE IF NOT EXISTS client (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    ville VARCHAR(255) DEFAULT 'Safi',
    email VARCHAR(255)
);
CREATE TABLE IF NOT EXISTS commande (
    id_commande INT PRIMARY KEY AUTO_INCREMENT,
    date_commande DATE,
    statut VARCHAR(255),
    client_id INT NOT NULL,
    FOREIGN key (client_id) references client(id) on delete cascade
);
CREATE TABLE IF NOT EXISTS ligne_commande(
    id_plante INT ,
    id_commande INT ,
    quantite INT check(quantite>=0),
    prix_unitaire DECIMAL(10,2),
    PRIMARY key (id_plante,id_commande),
    FOREIGN key(id_plante) references plante(id) on delete cascade,
    FOREIGN key(id_commande) references commande(id_commande) on delete cascade
);