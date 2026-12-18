USE boutique_commandes;

-- Insérer au moins 4 clients.
INSERT INTO clients (id, nom, prenom, email)
VALUES
  (1, 'El Moudnib', 'Saad', 'saad@gmail.com'),
  (2, 'El Moudnib', 'Nassime', 'nassime@gmail.com'),
  (3, 'El Alaoui', 'Ilyasse', 'ilyasse@gmail.com'),
  (4, 'Bennani', 'Youssef', 'youssef@gmail.com');

-- Insérer au moins 3 cartes de fidélité.
INSERT INTO cartes_fidelite (id, numero_carte, date_creation, client_id)
VALUES
  (1, 'CF-2026-001', '2026-01-15', 1),
  (2, 'CF-2026-002', '2026-02-10', 2),
  (3, 'CF-2026-003', '2026-03-05', 4);

-- Insérer au moins 6 commandes.
INSERT INTO commandes (id, date_commande, montant_total, client_id)
VALUES
  (1, '2026-04-02 10:15:00', 145.00, 1),
  (2, '2026-04-10 16:40:00', 85.00, 1),
  (3, '2026-04-12 11:20:00', 220.50, 2),
  (4, '2026-04-15 18:05:00', 65.00, 3),
  (5, '2026-04-18 09:50:00', 110.00, 2),
  (6, '2026-04-20 14:30:00', 45.00, 3);