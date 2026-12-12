\set ON_ERROR_STOP on

BEGIN;

INSERT INTO catalog.methods(name) VALUES
    ('Transit'),
    ('Radial Velocity'),
    ('Microlensing'),
    ('Imaging'),
    ('Pulsar Timing'),
    ('Astrometry');

INSERT INTO catalog.observatories(name) VALUES
    ('Kepler'),
    ('TESS'),
    ('HARPS'),
    ('Spitzer'),
    ('Hubble'),
    ('Subaru'),
    ('OGLE'),
    ('VLT'),
    ('Gemini'),
    ('Arecibo'),
    ('Gaia');

INSERT INTO catalog.stars(name, distance_pc) VALUES
    ('Demo Star 1', 4.2),
    ('Demo Star 2', 12.5),
    ('Demo Star 3', 18.7),
    ('Demo Star 4', 25.3),
    ('Demo Star 5', 32.1),
    ('Demo Star 6', 45.6),
    ('Demo Star 7', 58.2),
    ('Demo Star 8', 70.4);

INSERT INTO catalog.planets(
    name, star_id, method_id, observatory_id,
    mass, radius, discovery_year
) VALUES
    ('Demo Planet 1',  1, 1, 1, 1.2, 1.1, 2014),
    ('Demo Planet 2',  1, 2, 3, 5.4, 2.1, 2016),
    ('Demo Planet 3',  1, 1, 2, 0.8, 0.9, 2020),
    ('Demo Planet 4',  2, 1, 1, 2.3, 1.4, 2015),
    ('Demo Planet 5',  2, 2, 3, 8.5, 2.7, 2018),
    ('Demo Planet 6',  2, 1, 2, 1.5, 1.2, 2021),
    ('Demo Planet 7',  3, 3, 7, 12.4, 3.2, 2017),
    ('Demo Planet 8',  3, 1, 1, 0.9, 1.0, 2019),
    ('Demo Planet 9',  4, 4, 8, 20.1, 4.5, 2012),
    ('Demo Planet 10', 4, 2, 3, 6.7, 2.3, 2016),
    ('Demo Planet 11', 5, 1, 2, NULL, 1.3, 2022),
    ('Demo Planet 12', 5, 1, 1, 3.2, 1.6, 2015),
    ('Demo Planet 13', 5, 3, 7, 15.3, 3.8, 2018),
    ('Demo Planet 14', 6, 4, 6, 25.2, 5.1, 2013),
    ('Demo Planet 15', 6, 2, 3, 4.1, 1.8, 2020),
    ('Demo Planet 16', 7, 5, 10, 2.7, 1.5, 2005),
    ('Demo Planet 17', 7, 1, 2, 1.1, 1.0, 2023),
    ('Demo Planet 18', 8, 2, NULL, 7.3, 2.5, 2019),
    ('Demo Planet 19', 8, 1, 2, 0.7, 0.8, 2024),
    ('Demo Planet 20', 8, 4, 9, 18.6, NULL, 2017);

INSERT INTO catalog.habitability(
    planet_id, in_zone, equilibrium_k
) VALUES
    (1,  TRUE,  280),
    (2,  FALSE, 450),
    (3,  TRUE,  260),
    (4,  TRUE,  300),
    (5,  FALSE, 510),
    (6,  TRUE,  290),
    (7,  FALSE, 180),
    (8,  TRUE,  275),
    (9,  FALSE, 150),
    (10, FALSE, 380),
    (11, TRUE,  NULL),
    (12, TRUE,  310),
    (13, FALSE, 420),
    (14, FALSE, 120),
    (15, TRUE,  295),
    (16, FALSE, 350),
    (17, TRUE,  285),
    (18, FALSE, 400);

COMMIT;
