DROP TABLE IF EXISTS ligne_commande;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS categorie;
DROP TABLE IF EXISTS gestionnaire;


CREATE TABLE
  categorie (
    id int PRIMARY KEY AUTO_INCREMENT,
    nom varchar(100) UNIQUE NOT NULL
  );

CREATE TABLE
  plante (
    id int PRIMARY KEY AUTO_INCREMENT,
    nom varchar(100) NOT NULL,
    prix_vente decimal(8, 2) NOT NULL CHECK (prix_vente > 0),
    stock int NOT NULL DEFAULT 0 CHECK (stock >= 0),
    seuil_alerte int NOT NULL DEFAULT 5 CHECK (seuil_alerte >= 0),
    categorie_id int NOT NULL
  );
CREATE TABLE
  client (
    id int PRIMARY KEY AUTO_INCREMENT,
    nom varchar(100) NOT NULL,
    ville varchar(100) NOT NULL,
    telephone varchar(20) NOT NULL,
    email varchar(100) UNIQUE NOT NULL,
    mot_de_passe varchar(255) NULL
  );
CREATE TABLE
    gestionnaire (
                     id int PRIMARY KEY AUTO_INCREMENT,
                     nom varchar(100) NOT NULL,
                     email varchar(100) UNIQUE NOT NULL,
                     telephone varchar(20) NOT NULL,
                     mot_de_passe varchar(255) NOT NULL
);
CREATE TABLE
  commande (
    id int PRIMARY KEY AUTO_INCREMENT,
    date_commande date NOT NULL,
    statut varchar(20) NOT NULL DEFAULT 'en attente' CHECK (statut IN ('en attente', 'livrée', 'annulée')),
    client_id int NOT NULL
  );

CREATE TABLE
  ligne_commande (
    commande_id int,
    plante_id int,
    quantite int NOT NULL CHECK (quantite >= 1),
    prix_unitaire decimal(8, 2) NOT NULL CHECK (prix_unitaire > 0),
    PRIMARY KEY (commande_id, plante_id)
  );

ALTER TABLE plante ADD FOREIGN KEY (categorie_id) REFERENCES categorie (id) ON DELETE RESTRICT;
ALTER TABLE commande ADD FOREIGN KEY (client_id) REFERENCES client (id);
ALTER TABLE ligne_commande ADD FOREIGN KEY (commande_id) REFERENCES commande (id);
ALTER TABLE ligne_commande ADD FOREIGN KEY (plante_id) REFERENCES plante (id);


INSERT INTO
    categorie (nom)
VALUES
    ("Aromatique"),
    ("Plante d'intérieur"),
    ("Arbre fruitier"),
    ("Succulente"),
    ("Plante ornementale");

INSERT INTO
    plante (
    nom,
    prix_vente,
    stock,
    seuil_alerte,
    categorie_id
)
VALUES
    ("Menthe Verte", 15.5, 52, 0, 1),
    ("Menthe Poivrée", 120, 100, 4, 1),
    ("Basilic Grand Vert", 10, 80, 10, 1),
    ("Romarin Officinal", 12.0, 10, 6, 1),
    ('Monstera deliciosa', 150.00, 8, 3, 2),
    ('Ficus elastica', 95.00, 2, 4, 2),
    ('Pothos doré', 45.00, 18, 5, 2),
    ('Spathiphyllum', 65.00, 11, 4, 2),
    ('Citronnier 4 saisons', 180.00, 7, 3, 3),
    ('Olivier ornemental', 220.00, 3, 3, 3),
    ('Figuier commun', 140.00, 9, 3, 3),
    ('Grenadier nain', 130.00, 6, 2, 3),
    ('Aloe vera', 30.00, 25, 6, 4),
    ('Cactus cierge', 45.00, 14, 5, 4),
    ('Echeveria elegans', 25.00, 5, 5, 4),
    ('Jasmin étoilé', 55.00, 12, 4, 2);


-- client
INSERT INTO
    client (nom, ville, telephone, email)
VALUES
    (
        'Yasmine El Amrani',
        'safi',
        '0600000001',
        'cl1@email.com'
    ),
    (
        'Omar Benali',
        'fes',
        '0600000002',
        'cl2@email.com'
    ),
    (
        'Salma Idrissi',
        'rabat',
        '0600000003',
        'cl3@email.com'
    ),
    (
        'Karim Tazi',
        'casablanca',
        '0600000004',
        'cl4@email.com'
    ),
    (
        'Nadia Berrada',
        'marrakech',
        '0600000005',
        'cl5@email.com'
    ),
    (
        'Hamza Alaoui',
        'agadir',
        '0600000006',
        'cl6@email.com'
    ),
    (
        'Lina Mansouri',
        'tanger',
        '0600000007',
        'cl7@email.com'
    ),
    (
        'Reda Chraibi',
        'meknes',
        '0600000008',
        'cl8@email.com'
    ),
    (
        'Sara Benali',
        'oujda',
        '0600000009',
        'cl9@email.com'
    ),
    (
        'Adam El Fassi',
        'kenitra',
        '0600000010',
        'cl10@email.com'
    );

-- commande
INSERT INTO
    commande (date_commande, statut, client_id)
VALUES
    ('2026-11-02', 'livrée', 1),
    ('2026-11-05', 'livrée', 2),
    ('2026-11-10', 'livrée', 1),
    ('2026-11-14', 'annulée', 3),
    ('2026-11-18', 'livrée', 4),
    ('2026-11-22', 'en attente', 5),
    ('2026-11-27', 'livrée', 2),
    ('2026-12-01', 'livrée', 6),
    ('2026-12-08', 'en attente', 7),
    ('2026-12-12', 'en attente', 1);


-- ligne_commande
INSERT INTO
    ligne_commande (commande_id, plante_id, quantite, prix_unitaire)
VALUES
    (1, 1, 4, 15.50),
    (1, 5, 1, 150.00),
    (2, 9, 2, 180.00),
    (2, 13, 3, 30.00),
    (3, 2, 2, 120.00),
    (3, 4, 5, 12.00),
    (4, 6, 1, 95.00),
    (5, 10, 1, 220.00),
    (5, 14, 2, 45.00),
    (6, 7, 3, 45.00),
    (7, 11, 2, 140.00),
    (7, 3, 6, 10.00),
    (8, 8, 2, 65.00),
    (8, 12, 1, 130.00),
    (9, 15, 4, 25.00),
    (10, 1, 10, 15.50),
    (10, 13, 2, 30.00);
-- comptes de test
INSERT INTO gestionnaire (nom, email, telephone, mot_de_passe)
VALUES
    ('Gestionnaire FloraDesk', 'admin@floradesk.ma', '0600000101', '$2y$10$.Uf47SohiPEPu0FckFRYfOr.Y2KGSa8H8WwnKZqu8MgWGfJyISzte'),
    ('Gestionnaire FloraDesk 2', 'gestion@floradesk.ma', '0600000102', '$2y$10$.Uf47SohiPEPu0FckFRYfOr.Y2KGSa8H8WwnKZqu8MgWGfJyISzte');

UPDATE client
SET mot_de_passe = '$2y$10$u40/M/mbVq3hya/9JBPOFedGkJkBrWPwEgft91Vt1VuQLgo13w.LG'
WHERE email IN ('cl1@email.com', 'cl2@email.com');
