INSERT INTO client (nom, prenom, tel, email, ville, date_permis)
VALUES
('El Amrani', 'Karim', '0612345601', 'karim.elamrani@exemple.ma', 'Nador', '2015-06-12'),
('Benali', 'Sara', '0623456702', 'sara.benali@example.ma', 'Nador', '2019-03-04'),
('Ouazzani', 'Mehdi', '0634567803', 'mehdi.ouazzani@exemple.ma', 'Selouane', '2012-11-20'),
('Haddou', 'Nadia', '0645678904', 'nadia.haddou@exemple.ma', 'Nador', '2020-09-15'),
('Martin', 'Julien', '0656789005', 'julien.martin@exemple.fr', 'Lyon', '2010-01-08'),
('Ait Brahim', 'Youssra', '0667890106', 'youssra.aitbrahim@exemple.ma', 'Zaio', '2018-07-30'),
('Tahiri', 'Omar', '0678901207', 'omar.tahiri@exemple.ma', 'Nador', '2016-05-22'),
('Rahmouni', 'Imane', '0689012308', 'imane.rahmouni@exemple.ma', 'Al Hoceima', '2021-02-11');

INSERT INTO vehicule (immatriculation, marque, modele, annee, carburant, couleur, prix_par_jour, kilometrage)
VALUES
('48213-A-6', 'Dacia', 'Logan', 2021, 'diesel', 'blanc', 25000, 45200),
('51877-B-6', 'Renault', 'Clio 5', 2022, 'essence', 'gris', 30000, 31800),
('60342-A-6', 'Peugeot', '208', 2023, 'essence', 'rouge', 35000, 18900),
('37129-D-6', 'Hyundai', 'Accent', 2020, 'diesel', 'noir', 28000, 78400),
('55901-B-6', 'Dacia', 'Duster', 2022, 'diesel', 'bleu', 45000, 40150),
('62458-A-6', 'Toyota', 'Corolla Hybride', 2024, 'hybride', 'blanc', 60000, 9600);

INSERT INTO reservation (client_id, vehicule_id, date_debut, date_fin, prix_par_jour_applique, caution, statut)
VALUES
((SELECT client_id FROM client WHERE tel = '0612345601'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), '2026-09-05', '2026-09-08', 25000, 200000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0656789005'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '62458-A-6'), '2026-09-10', '2026-09-20', 60000, 500000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0623456702'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '51877-B-6'), '2026-09-12', '2026-09-14', 30000, 150000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0678901207'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '55901-B-6'), '2026-09-18', '2026-09-25', 45000, 300000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0634567803'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '37129-D-6'), '2026-09-28', '2026-10-01', 28000, 0, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0612345601'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '51877-B-6'), '2026-10-10', '2026-10-12', 30000, 150000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0645678904'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), '2026-10-15', '2026-10-18', 25000, 200000, 'annulee'),
((SELECT client_id FROM client WHERE tel = '0678901207'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '62458-A-6'), '2026-10-20', '2026-10-23', 60000, 400000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0667890106'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '55901-B-6'), '2026-10-28', '2026-11-02', 45000, 300000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0689012308'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '60342-A-6'), '2026-11-05', '2026-11-07', 35000, 200000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0623456702'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '37129-D-6'), '2026-11-10', '2026-11-15', 28000, 150000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0678901207'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), '2026-11-14', '2026-11-16', 25000, 200000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0612345601'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '62458-A-6'), '2026-11-20', '2026-11-24', 60000, 400000, 'terminee'),
((SELECT client_id FROM client WHERE tel = '0656789005'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '55901-B-6'), '2026-12-01', '2026-12-05', 45000, 300000, 'annulee'),
((SELECT client_id FROM client WHERE tel = '0634567803'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '60342-A-6'), '2026-12-10', '2026-12-18', 35000, 200000, 'en_cours'),
((SELECT client_id FROM client WHERE tel = '0645678904'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), '2026-12-12', '2026-12-20', 25000, 200000, 'en_cours'),
((SELECT client_id FROM client WHERE tel = '0667890106'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '51877-B-6'), '2026-12-19', '2026-12-22', 30000, 150000, 'confirmee'),
((SELECT client_id FROM client WHERE tel = '0689012308'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '37129-D-6'), '2026-12-26', '2026-12-28', 28000, 150000, 'en_attente'),
((SELECT client_id FROM client WHERE tel = '0678901207'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '55901-B-6'), '2027-01-05', '2027-01-09', 45000, 300000, 'en_attente'),
((SELECT client_id FROM client WHERE tel = '0623456702'), (SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), '2027-01-15', '2027-01-17', 25000, 200000, 'confirmee');

INSERT INTO paiement (
    reservation_id, date_paiement, montant, mode_de_paiement
)
VALUES
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0612345601' AND v.immatriculation = '48213-A-6' AND r.date_debut = '2026-09-05'), '2026-09-08', 75000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0656789005' AND v.immatriculation = '62458-A-6' AND r.date_debut = '2026-09-10'), '2026-09-10', 300000, 'carte'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0656789005' AND v.immatriculation = '62458-A-6' AND r.date_debut = '2026-09-10'), '2026-09-20', 300000, 'carte'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0623456702' AND v.immatriculation = '51877-B-6' AND r.date_debut = '2026-09-12'), '2026-09-14', 60000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0678901207' AND v.immatriculation = '55901-B-6' AND r.date_debut = '2026-09-18'), '2026-09-25', 315000, 'virement'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0634567803' AND v.immatriculation = '37129-D-6' AND r.date_debut = '2026-09-28'), '2026-10-01', 84000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0612345601' AND v.immatriculation = '51877-B-6' AND r.date_debut = '2026-10-10'), '2026-10-12', 60000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0678901207' AND v.immatriculation = '62458-A-6' AND r.date_debut = '2026-10-20'), '2026-10-23', 180000, 'carte'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0667890106' AND v.immatriculation = '55901-B-6' AND r.date_debut = '2026-10-28'), '2026-11-02', 225000, 'virement'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0689012308' AND v.immatriculation = '60342-A-6' AND r.date_debut = '2026-11-05'), '2026-11-07', 70000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0623456702' AND v.immatriculation = '37129-D-6' AND r.date_debut = '2026-11-10'), '2026-11-15', 100000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0678901207' AND v.immatriculation = '48213-A-6' AND r.date_debut = '2026-11-14'), '2026-11-16', 50000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0612345601' AND v.immatriculation = '62458-A-6' AND r.date_debut = '2026-11-20'), '2026-11-24', 240000, 'carte'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0634567803' AND v.immatriculation = '60342-A-6' AND r.date_debut = '2026-12-10'), '2026-12-10', 140000, 'especes'),
((SELECT r.reservation_id FROM reservation r JOIN client c ON r.client_id = c.client_id JOIN vehicule v ON r.vehicule_id = v.vehicule_id WHERE c.tel = '0645678904' AND v.immatriculation = '48213-A-6' AND r.date_debut = '2026-12-12'), '2026-12-12', 100000, 'especes');

INSERT INTO entretien (
    vehicule_id, `type`, date_prevue, date_realisee, cout
)
VALUES
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), 'vidange', '2026-09-20', '2026-09-20', 45000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '37129-D-6'), 'pneus', '2026-10-05', '2026-10-06', 180000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '62458-A-6'), 'revision', '2026-10-28', '2026-10-29', 120000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '55901-B-6'), 'freins', '2026-11-05', '2026-11-05', 65000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '51877-B-6'), 'vidange', '2026-11-18', '2026-11-18', 40000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '60342-A-6'), 'controle technique', '2026-12-28', NULL, 30000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '37129-D-6'), 'courroie distribution', '2027-01-08', NULL, 250000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '48213-A-6'), 'vidange', '2027-01-02', NULL, 45000),
((SELECT vehicule_id FROM vehicule WHERE immatriculation = '62458-A-6'), 'revision', '2027-03-15', NULL, 120000);