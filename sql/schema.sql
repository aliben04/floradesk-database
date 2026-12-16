CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS plante (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL UNIQUE,
    prix_vente DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE IF NOT EXISTS fournisseur (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    ville VARCHAR(255) DEFAULT 'Safi'
);

CREATE TABLE IF NOT EXISTS plante_fournisseur (
    prix_achat DECIMAL(10,2) NOT NULL,
    fournisseur_id INT NOT NULL,
    plante_id INT NOT NULL,
    PRIMARY KEY (fournisseur_id, plante_id),
    FOREIGN KEY (fournisseur_id) REFERENCES fournisseur(id),
    FOREIGN KEY (plante_id) REFERENCES plante(id)
);

CREATE TABLE IF NOT EXISTS client (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    ville VARCHAR(255) DEFAULT 'Safi',
    email VARCHAR(255)
);