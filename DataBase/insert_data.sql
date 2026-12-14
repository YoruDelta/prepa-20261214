INSERT INTO livreurs (nom) VALUES
    ('Rakoto Jean'),
    ('Rabe Paul');

INSERT INTO motos (numero) VALUES
    ('1234 TAA'),
    ('5678 TBB');

INSERT INTO lieux (nom) VALUES
    ('Analakely'),
    ('Ivandry');

INSERT INTO tournees (id_livreur, id_moto, id_lieu, date_debut, date_fin, distance, montant_recette, montant_carburant) VALUES
    (1, 1, 1, '2026-12-14 08:00:00', '2026-12-14 12:00:00', 45.50, 60000, 15000),
    (2, 2, 2, '2026-12-14 09:00:00', '2026-12-14 15:30:00', 62.00, 85000, 20000);