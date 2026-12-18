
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
