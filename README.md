# Kraya — base de données de location de voitures

> **Brief 12 · Sprint 4 · Amajjoute Salim · 17/12/2026 à 17h00**

## 1. Présentation

Kraya est une agence de location de voitures qui souhaite organiser la gestion de ses clients, véhicules, réservations, paiements et entretiens.
Ce projet consiste à concevoir et mettre en place une base de données relationnelle avec MySQL afin de centraliser les informations et de garantir leur cohérence.
Le dépôt contient le modèle relationnel, les scripts SQL de création et d'alimentation, les requêtes métier ainsi que les captures de tests.

## 2. Installation

**SGBD choisi : MySQL 26.10.0** (version indiquée pour l'environnement du projet).

### Prérequis

- MySQL installé et serveur démarré.
- Accès à un compte MySQL autorisé à créer une base de données.

### Création de la base et exécution des scripts

Depuis le terminal, à la racine du projet :

```bash
mysql -u root -p
```

Puis dans le client MySQL :

```sql
CREATE DATABASE kraya;
EXIT;
```

Exécuter ensuite les scripts dans cet ordre :

```bash
mysql -u root -p kraya < schema.sql
mysql -u root -p kraya < seed.sql
mysql -u root -p kraya < query.sql
```

Le fichier `schema.sql` crée les cinq tables. Le fichier `seed.sql` insère les données de test. Le fichier `query.sql` contient les dix requêtes métier US-05 et US-06.

> **Attention :** les scripts `schema.sql` et `seed.sql` ne sont pas des scripts de réinitialisation. Si les tables ou les données existent déjà, leur réexécution peut provoquer des erreurs de tables existantes ou de doublons. Pour repartir de zéro, sauvegarder les données utiles puis recréer la base avant de relancer les scripts.

## 3. Modélisation

### Entités et attributs

| Entité | Attributs principaux | Clé primaire |
|---|---|---|
| Client | nom, prenom, tel, email, ville, date_permis | `client_id` |
| Véhicule | immatriculation, marque, modele, annee, carburant, couleur, prix_par_jour, kilometrage | `vehicule_id` |
| Réservation | client_id, vehicule_id, date_debut, date_fin, prix_par_jour_applique, caution, statut, date_creation | `reservation_id` |
| Paiement | reservation_id, date_paiement, montant, mode_de_paiement | `paiement_id` |
| Entretien | vehicule_id, type, date_prevue, date_realisee, cout | `entretien_id` |

### Relations et cardinalités

| Relation | Cardinalité | Clé étrangère |
|---|---|---|
| Client → Réservation | 1:N | `reservation.client_id` |
| Véhicule → Réservation | 1:N | `reservation.vehicule_id` |
| Réservation → Paiement | 1:N | `paiement.reservation_id` |
| Véhicule → Entretien | 1:N | `entretien.vehicule_id` |

La relation conceptuelle entre **Client** et **Véhicule** est de type N:N au fil du temps : un client peut louer plusieurs véhicules et un véhicule peut être loué par plusieurs clients. Cette relation est résolue par l'entité associative **Réservation**, qui porte également les dates, le prix appliqué, la caution et le statut de chaque location.

### ERD

![Diagramme ERD de Kraya](docs/Erd_Diagramme_kari.png)

## 4. Choix de modélisation (justifiés)

1. **Utilisation de la table `reservation` comme table associative entre Client et Véhicule.**  
   **Pourquoi :** la relation entre clients et véhicules est de type N:N dans le temps. La réservation permet de transformer cette relation en deux relations 1:N et de stocker les informations propres à chaque location (dates, prix appliqué, caution et statut).

2. **Utilisation de clés étrangères avec `ON DELETE RESTRICT` pour les relations Client/Réservation, Véhicule/Réservation et Véhicule/Entretien.**  
   **Pourquoi :** empêcher la suppression d'un client ou d'un véhicule encore référencé protège l'historique des réservations et des entretiens. Une suppression ne doit pas rendre ces informations orphelines.

3. **Utilisation de `ON DELETE CASCADE` entre Réservation et Paiement.**  
   **Pourquoi :** dans le modèle actuel, un paiement dépend d'une réservation. Si une réservation est supprimée, ses paiements associés sont automatiquement supprimés. Cette règle est différente de celle appliquée aux véhicules et clients, dont l'historique est protégé par `RESTRICT`.

4. **Utilisation de contraintes `CHECK`, `UNIQUE`, `NOT NULL` et `ENUM`.**  
   **Pourquoi :** ces contraintes valident les données directement dans la base : immatriculation et téléphone uniques, montants et kilométrages valides, dates cohérentes et valeurs de statut/mode de paiement limitées aux choix prévus.

5. **Stockage des montants en nombres entiers représentant des centimes.**  
   **Pourquoi :** cela évite les imprécisions de calcul associées aux nombres décimaux à virgule flottante. Par exemple, `25000` représente `250,00 DH`.

## 5. Contraintes d'intégrité

| Table | Contrainte | Type | Règle de gestion |
|---|---|---|---|
| `client` | `client_id` | PK | Identifiant unique généré automatiquement. |
| `client` | `nom`, `prenom`, `tel`, `date_permis` | NOT NULL | Ces informations sont obligatoires. |
| `client` | `tel` | UNIQUE | Un numéro de téléphone ne peut être attribué à plusieurs clients. |
| `vehicule` | `vehicule_id` | PK | Identifiant unique généré automatiquement. |
| `vehicule` | `immatriculation` | UNIQUE, NOT NULL | Chaque véhicule possède une immatriculation unique et obligatoire. |
| `vehicule` | `prix_par_jour` | NOT NULL, CHECK | Le prix journalier doit être compris entre 20 000 et 80 000 centimes. |
| `vehicule` | `kilometrage` | NOT NULL, CHECK | Le kilométrage doit être supérieur ou égal à zéro. |
| `reservation` | `reservation_id` | PK | Identifiant unique généré automatiquement. |
| `reservation` | `client_id`, `vehicule_id` | FK, NOT NULL | Chaque réservation référence un client et un véhicule existants. |
| `reservation` | `client_id` → `client.client_id` | FK, ON DELETE RESTRICT | Un client référencé par une réservation ne peut pas être supprimé. |
| `reservation` | `vehicule_id` → `vehicule.vehicule_id` | FK, ON DELETE RESTRICT | Un véhicule référencé par une réservation ne peut pas être supprimé. |
| `reservation` | `(client_id, date_debut)` | UNIQUE | Un même client ne peut pas avoir deux réservations avec la même date de début. |
| `reservation` | `date_fin > date_debut` | CHECK | La date de fin doit être postérieure à la date de début. |
| `reservation` | `prix_par_jour_applique` | CHECK | Le prix appliqué doit être compris entre 20 000 et 80 000 centimes. |
| `reservation` | `caution` | DEFAULT, CHECK | La caution vaut 0 par défaut et doit être comprise entre 0 et 500 000 centimes. |
| `reservation` | `statut` | ENUM, DEFAULT | Le statut est limité à `en_attente`, `confirmee`, `en_cours`, `terminee`, `annulee`; valeur par défaut : `en_attente`. |
| `paiement` | `paiement_id` | PK | Identifiant unique généré automatiquement. |
| `paiement` | `reservation_id` | FK, NOT NULL | Chaque paiement est associé à une réservation existante. |
| `paiement` | `reservation_id` → `reservation.reservation_id` | FK, ON DELETE CASCADE | La suppression d'une réservation entraîne la suppression de ses paiements. |
| `paiement` | `montant` | NOT NULL, CHECK | Le montant doit être strictement positif. |
| `paiement` | `mode_de_paiement` | NOT NULL, ENUM | Valeurs autorisées : `especes`, `carte`, `virement`. |
| `entretien` | `entretien_id` | PK | Identifiant unique généré automatiquement. |
| `entretien` | `vehicule_id` | FK, NOT NULL, ON DELETE RESTRICT | Chaque entretien concerne un véhicule existant; un véhicule référencé ne peut pas être supprimé. |
| `entretien` | `cout` | NOT NULL, CHECK | Le coût doit être supérieur ou égal à zéro. |
| `entretien` | `date_realisee` | CHECK | La date réelle peut être `NULL` si l'entretien n'est pas encore réalisé; sinon elle doit être supérieure ou égale à la date prévue. |

**Suppression d'un véhicule référencé :** la suppression est refusée (`ON DELETE RESTRICT`) si le véhicule est encore référencé dans `reservation` ou `entretien`. Cette règle préserve l'intégrité référentielle et l'historique du véhicule. Le test correspondant est illustré dans `docs/captures/suppression_ligne_referencee.png`.

**Limite connue :** la contrainte `UNIQUE(client_id, date_debut)` empêche deux réservations du même client à la même date de début, mais ne suffit pas à empêcher tous les chevauchements de dates pour un même véhicule. La disponibilité est donc vérifiée par la requête métier; une règle complète anti-chevauchement nécessiterait un contrôle supplémentaire.

## 6. Nettoyage des données brutes

Les fichiers CSV bruts ne figurent pas dans l'archive du projet fournie pour cette rédaction. Il n'est donc pas possible d'attester ici des anomalies précises, des lignes corrigées ou écartées sans consulter ces fichiers.

| Fichier | Anomalie repérée | Décision | Justification |
|---|---|---|---|
| Fichiers CSV sources | À compléter après vérification des CSV originaux | À documenter | Ne pas inventer d'anomalies ni de corrections non vérifiées. |

> À compléter si les CSV originaux sont disponibles : relever chaque anomalie réellement observée (format, valeur manquante, doublon, date incohérente, valeur hors règle), préciser la ligne concernée, puis indiquer si elle a été corrigée ou écartée et pourquoi.

## 7. Jeu d'essai

Le script `seed.sql` contient les volumes suivants :

| Table | Nombre de lignes insérées |
|---|---:|
| `client` | 8 |
| `vehicule` | 6 |
| `reservation` | 20 |
| `paiement` | 15 |
| `entretien` | 9 |

Ces nombres correspondent aux INSERT présents dans le fichier `seed.sql`. Pour confirmer les volumes réellement présents dans votre base après exécution, utiliser :

```sql
SELECT 'client' AS table_name, COUNT(*) AS total FROM client
UNION ALL
SELECT 'vehicule', COUNT(*) FROM vehicule
UNION ALL
SELECT 'reservation', COUNT(*) FROM reservation
UNION ALL
SELECT 'paiement', COUNT(*) FROM paiement
UNION ALL
SELECT 'entretien', COUNT(*) FROM entretien;
```

### Tests d'erreur provoqués

- **Insertion d'une immatriculation en double :** la contrainte `UNIQUE` sur `vehicule.immatriculation` refuse l'insertion d'un véhicule possédant une immatriculation déjà enregistrée. Capture : `docs/captures/message_error_duplicate_immatriculation.png`.
- **Suppression d'une ligne référencée :** la suppression d'un véhicule référencé par une réservation ou un entretien est refusée par la contrainte de clé étrangère `ON DELETE RESTRICT` (erreur MySQL de type 1451). Capture : `docs/captures/suppression_ligne_referencee.png`.

## 8. Requêtes métier

Les dix requêtes sont regroupées dans le fichier `query.sql`. Chaque requête est numérotée et précédée d'un commentaire décrivant la question métier.

| N° | Question métier | Notions SQL utilisées |
|---:|---|---|
| 1 | Quels véhicules sont disponibles aujourd'hui ? | `NOT EXISTS`, sous-requête, `CURDATE()` |
| 2 | Quelles sont les réservations d'un client avec modèle et immatriculation ? | `INNER JOIN`, `WHERE` |
| 3 | Quel est le chiffre d'affaires par mois ? | `SUM()`, `GROUP BY`, `DATE_FORMAT()` |
| 4 | Quels clients n'ont aucune réservation ? | `LEFT JOIN`, `IS NULL` |
| 5 | Quels véhicules ont un prix journalier supérieur à la moyenne ? | `AVG()`, sous-requête |
| 6 | Combien de réservations existe-t-il pour chaque statut ? | `COUNT()`, `GROUP BY` |
| 7 | Quels clients ont effectué plus de deux réservations ? | `INNER JOIN`, `COUNT()`, `HAVING` |
| 8 | Quel est le total encaissé pour chaque véhicule ? | `LEFT JOIN`, `SUM()`, `COALESCE()` |
| 9 | Quels entretiens sont prévus dans les 30 prochains jours ? | `INNER JOIN`, `BETWEEN`, `DATE_ADD()` |
| 10 | Quels sont les trois véhicules les plus loués ? | `INNER JOIN`, `COUNT()`, `GROUP BY`, `ORDER BY`, `LIMIT` |

**Précisions sur les choix des requêtes :**
- La requête 1 considère qu'une réservation annulée ne bloque pas la disponibilité.
- La requête 2 utilise `client_id = 1` comme exemple; cette valeur peut être remplacée par l'identifiant du client recherché.
- Les requêtes 3 et 8 calculent les sommes à partir des paiements enregistrés. Les montants sont exprimés en centimes.
- La requête 7 compte toutes les réservations, quel que soit leur statut.
- La requête 10 exclut les réservations annulées du classement.

## 9. Difficultés rencontrées

| Problème | Recherche / analyse | Solution ou décision |
|---|---|---|
| Comprendre les relations entre les tables | Analyse des PK, FK et cardinalités du modèle relationnel | Utilisation des clés étrangères pour relier `client`, `vehicule`, `reservation`, `paiement` et `entretien`. |
| Comprendre les jointures SQL | Étude de `JOIN` et de la condition `ON` | Utilisation des clés primaires et étrangères correspondantes pour récupérer des données de plusieurs tables. |
| Préserver les données référencées lors d'une suppression | Vérification du comportement des contraintes FK | `ON DELETE RESTRICT` est utilisé pour les clients et véhicules référencés; `ON DELETE CASCADE` est utilisé pour les paiements dépendant d'une réservation. |
| Autoriser un entretien non encore réalisé | Une date de réalisation vide doit être possible | `date_realisee` accepte `NULL`; la contrainte autorise `NULL` ou une date réelle supérieure ou égale à la date prévue. |
| Empêcher les données invalides | Analyse des règles de gestion | Ajout de contraintes `UNIQUE`, `NOT NULL`, `DEFAULT`, `ENUM` et `CHECK`. |

## 10. Captures

Les captures de tests d'intégrité sont enregistrées dans `docs/captures/`.

### Diagramme ERD

![Diagramme ERD](docs/Erd_Diagramme_kari.png)

### Insertion d'une immatriculation en double

![Erreur d'immatriculation en double](docs/captures/message_error_duplicate_immatriculation.png)

### Suppression d'une ligne référencée

![Suppression d'une ligne référencée refusée](docs/captures/suppression_ligne_referencee.png)


### Résultats des requêtes métier

Les résultats des dix requêtes SQL (US-05 et US-06) sont obtenus par l'exécution du fichier `query.sql` sur la base de données `kraya`.

| Requête | Question métier | Résultat attendu |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui | Liste des véhicules disponibles |
| 2 | Réservations d'un client | Réservations avec modèle et immatriculation |
| 3 | Chiffre d'affaires par mois | Total des paiements regroupés par mois |
| 4 | Clients sans réservation | Liste des clients sans réservation |
| 5 | Véhicules au-dessus du prix moyen | Véhicules dont le prix dépasse la moyenne |
| 6 | Réservations par statut | Nombre de réservations pour chaque statut |
| 7 | Clients avec plus de 2 réservations | Liste des clients concernés |
| 8 | Total encaissé par véhicule | Somme des paiements par véhicule |
| 9 | Entretiens prévus dans 30 jours | Liste des entretiens à venir |
| 10 | Top 3 des véhicules les plus loués | Classement des trois véhicules les plus loués |