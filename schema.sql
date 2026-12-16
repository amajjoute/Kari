CREATE TABLE client(
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    prenom VARCHAR(150) NOT NULL,
    tel VARCHAR(10) NOT NULL UNIQUE,
    email VARCHAR(150),
    ville VARCHAR(150),
    date_permis DATE NOT NULL
);

CREATE TABLE vehicule(
    vehicule_id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque VARCHAR(150) NOT NULL,
    modele VARCHAR(150) NOT NULL,
    annee YEAR NOT NULL,
    carburant VARCHAR(150) NOT NULL,
    couleur VARCHAR(150) NOT NULL,
    prix_par_jour INT NOT NULL,
    kilometrage INT NOT NULL,

    CHECK(prix_par_jour BETWEEN 20000 AND 80000),
    check(kilometrage >= 0)
);

CREATE TABLE reservation(
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    
    client_id INT NOT NULL,
    vehicule_id INT NOT NULL,

    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,

    prix_par_jour_applique INT NOT NULL,
    caution INT NOT NULL DEFAULT 0,

    statut ENUM(
        'en_attente',
        'confirmee',
        'en_cours',
        'terminee',
        'annulee'
    ) NOT NULL DEFAULT 'en_attente',

    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(client_id)
        REFERENCES client(client_id)
        ON DELETE RESTRICT,
    
    FOREIGN KEY(vehicule_id)
        REFERENCES vehicule(vehicule_id)
        ON DELETE RESTRICT,

    UNIQUE(client_id, date_debut),

    check(date_fin > date_debut),
    check(prix_par_jour_applique BETWEEN 20000 AND 80000),
    check(caution BETWEEN 0 AND 500000)
);

CREATE TABLE entretien(
    entretien_id INT AUTO_INCREMENT PRIMARY KEY,

    vehicule_id INT NOT NULL,
    
    type VARCHAR(150) NOT NULL,

    date_prevue DATE NOT NULL,
    date_realisee DATE NULL,

    cout INT NOT NULL,

    FOREIGN KEY(vehicule_id)
        REFERENCES vehicule(vehicule_id)
        ON DELETE RESTRICT,

    check(cout >= 0),
    CHECK(date_realisee IS NULL OR date_realisee >= date_prevue)
);

CREATE TABLE paiement(
    paiement_id INT AUTO_INCREMENT PRIMARY KEY,

    reservation_id INT NOT NULL,

    date_paiement DATE NOT NULL,
    montant INT NOT NULL,
    mode_de_paiement ENUM(
        'especes',
        'carte',
        'virement'
    ) NOT NULL,

    FOREIGN KEY(reservation_id)
        REFERENCES reservation(reservation_id)
        ON DELETE CASCADE,

    CHECK(montant >= 0)
);