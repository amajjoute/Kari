
-- ============================================
-- US-05 : REQUÊTES MÉTIER 1 À 5
-- ============================================

-- 1. Quels véhicules sont disponibles aujourd'hui ?
-- Un véhicule n'est pas disponible s'il possède une réservation
-- non annulée qui couvre la date actuelle.

SELECT
    v.vehicule_id,
    v.marque,
    v.modele,
    v.immatriculation
FROM vehicule v
WHERE NOT EXISTS (
    SELECT 1
    FROM reservation r
    WHERE r.vehicule_id = v.vehicule_id
      AND r.date_debut <= CURDATE()
      AND r.date_fin >= CURDATE()
      AND r.statut <> 'annulee'
);


-- 2. Quelles sont les réservations d'un client,
-- avec le modèle et l'immatriculation du véhicule ?
-- Remplacer 1 par le client_id souhaité.

SELECT
    r.reservation_id,
    r.date_debut,
    r.date_fin,
    v.modele,
    v.immatriculation
FROM reservation r
INNER JOIN vehicule v
    ON r.vehicule_id = v.vehicule_id
WHERE r.client_id = 1;


-- 3. Quel est le chiffre d'affaires par mois ?
-- On utilise les paiements réellement enregistrés,
-- regroupés selon leur date de paiement.

SELECT
    DATE_FORMAT(date_paiement, '%Y-%m') AS mois,
    SUM(montant) AS chiffre_affaires_centimes
FROM paiement
GROUP BY DATE_FORMAT(date_paiement, '%Y-%m')
ORDER BY mois;


-- 4. Quels clients n'ont effectué aucune réservation ?
-- LEFT JOIN conserve tous les clients.
-- IS NULL identifie ceux sans réservation correspondante.

SELECT
    c.client_id,
    c.nom,
    c.prenom
FROM client c
LEFT JOIN reservation r
    ON c.client_id = r.client_id
WHERE r.reservation_id IS NULL;


-- 5. Quels véhicules ont un prix journalier supérieur
-- au prix journalier moyen de tous les véhicules ?

SELECT
    vehicule_id,
    marque,
    modele,
    prix_par_jour
FROM vehicule
WHERE prix_par_jour > (
    SELECT AVG(prix_par_jour)
    FROM vehicule
);

-- ============================================
-- US-06 : REQUÊTES MÉTIER 6 À 10
-- ============================================

-- 6. Combien de réservations existe-t-il pour chaque statut ?

SELECT
    statut,
    COUNT(*) AS nombre_reservations
FROM reservation
GROUP BY statut;


-- 7. Quels clients ont effectué plus de 2 réservations ?

SELECT
    c.client_id,
    c.nom,
    c.prenom,
    COUNT(r.reservation_id) AS nombre_reservations
FROM client c
INNER JOIN reservation r
    ON c.client_id = r.client_id
GROUP BY
    c.client_id,
    c.nom,
    c.prenom
HAVING COUNT(r.reservation_id) > 2;


-- 8. Quel est le total encaissé pour chaque véhicule ?
-- On additionne les paiements liés aux réservations de chaque véhicule.
-- Les véhicules sans paiement affichent 0.

SELECT
    v.vehicule_id,
    v.marque,
    v.modele,
    v.immatriculation,
    COALESCE(SUM(p.montant), 0) AS total_encaisse_centimes
FROM vehicule v
LEFT JOIN reservation r
    ON v.vehicule_id = r.vehicule_id
LEFT JOIN paiement p
    ON r.reservation_id = p.reservation_id
GROUP BY
    v.vehicule_id,
    v.marque,
    v.modele,
    v.immatriculation;


-- 9. Quels entretiens sont prévus dans les 30 prochains jours ?

SELECT
    e.entretien_id,
    v.marque,
    v.modele,
    v.immatriculation,
    e.type,
    e.date_prevue
FROM entretien e
INNER JOIN vehicule v
    ON e.vehicule_id = v.vehicule_id
WHERE e.date_prevue BETWEEN CURDATE()
    AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY e.date_prevue ASC;


-- 10. Quels sont les 3 véhicules les plus loués ?
-- On exclut les réservations annulées du classement.

SELECT
    v.vehicule_id,
    v.marque,
    v.modele,
    v.immatriculation,
    COUNT(r.reservation_id) AS nombre_locations
FROM vehicule v
INNER JOIN reservation r
    ON v.vehicule_id = r.vehicule_id
WHERE r.statut <> 'annulee'
GROUP BY
    v.vehicule_id,
    v.marque,
    v.modele,
    v.immatriculation
ORDER BY nombre_locations DESC
LIMIT 3;
