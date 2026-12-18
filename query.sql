USE boutique_commandes;

-- 1. Lister tous les clients.
SELECT id, nom, prenom, email
FROM clients;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT id, date_commande, montant_total, client_id
FROM commandes
WHERE montant_total >= 100
ORDER BY montant_total DESC;

-- 3. Lister les clients qui ont une carte de fidélité.
SELECT c.id, c.nom, c.prenom, c.email, cf.numero_carte, cf.date_creation
FROM clients c
INNER JOIN cartes_fidelite cf ON cf.client_id = c.id;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
SELECT c.id, c.nom, c.prenom, COUNT(cmd.id) AS nombre_commandes
FROM clients c
LEFT JOIN commandes cmd ON cmd.client_id = c.id
GROUP BY c.id, c.nom, c.prenom;

-- 5. Calculer le montant total des commandes.
SELECT SUM(montant_total) AS montant_total_commandes
FROM commandes;

-- 6. Trouver le montant de la commande la plus chère.
SELECT MAX(montant_total) AS commande_plus_chere
FROM commandes;

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
SELECT c.id, c.nom, c.prenom, COUNT(cmd.id) AS nombre_commandes
FROM clients c
INNER JOIN commandes cmd ON cmd.client_id = c.id
GROUP BY c.id, c.nom, c.prenom
HAVING COUNT(cmd.id) >= 2
ORDER BY nombre_commandes DESC;

-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO commandes (date_commande, montant_total, client_id)
VALUES (NOW(), 120.00, 1);

SET @cmd_id =last-insert-id();

-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE commandes
SET montant_total = 150.00
WHERE id = @cmd_id;

-- 8c. Supprimer cette même commande.
DELETE FROM commandes
WHERE id = @cmd_id;
