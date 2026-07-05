-- =====================================================
-- FutureKawa - Seed spécifique à l'instance Équateur (EC)
-- Exécuté par le socle (DataInitializer) au 1er démarrage si la base est vide.
-- Les utilisateurs par défaut (admin_user/manager_user/viewer_user) sont créés
-- par le socle : ce script ne gère QUE les données propres au pays.
-- =====================================================

INSERT INTO country (id, code_iso) VALUES (gen_random_uuid(), 'EC') ON CONFLICT DO NOTHING;

INSERT INTO warehouse (id, name, fk_country)
SELECT gen_random_uuid(), 'Bodega Central Quito', id
FROM country WHERE code_iso = 'EC';

-- 100 conteneurs CONT-EC-001 .. CONT-EC-100
INSERT INTO containers (id, reference, status, entry_date, fk_warehouse)
SELECT gen_random_uuid(), 'CONT-EC-' || LPAD(s.id::text, 3, '0'), 'COMPLIANT', now() - (random() * interval '60 days'), (SELECT id FROM warehouse WHERE name = 'Bodega Central Quito' LIMIT 1)
FROM generate_series(1, 100) AS s(id);

INSERT INTO sensors_type (id, sensor_type) VALUES (gen_random_uuid(), 'DHT22') ON CONFLICT DO NOTHING;

-- 100 capteurs SN-EC-001 .. SN-EC-100
INSERT INTO sensors (id, reference, entry_date, fk_sensor_type)
SELECT gen_random_uuid(), 'SN-EC-' || LPAD(s.id::text, 3, '0'), now() - interval '60 days', (SELECT id FROM sensors_type WHERE sensor_type = 'DHT22' LIMIT 1)
FROM generate_series(1, 100) AS s(id);

-- Association capteur <-> conteneur (même numéro de série)
UPDATE containers SET id_sensor = (SELECT id FROM sensors WHERE reference = 'SN-EC-' || SUBSTRING(containers.reference FROM 9))
WHERE reference LIKE 'CONT-EC-%';

-- Historique de mesures : climat andin de Quito (~18°C, ~65% d'humidité)
-- 100 mesures par capteur, une toutes les 6 heures
INSERT INTO measurements (id, temperature, humidity, created_at, fk_sensors)
SELECT gen_random_uuid(),
       16.5 + (random() * 3.0),  -- entre 16.5 et 19.5 °C
       63.0 + (random() * 4.0),  -- entre 63 et 67 %
       now() - (m.id * interval '6 hours'),
       s.id
FROM sensors s CROSS JOIN generate_series(1, 100) AS m(id);
