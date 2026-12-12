\set ON_ERROR_STOP on
BEGIN;

CREATE SCHEMA catalog;

CREATE TABLE catalog.stars (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE CHECK (length(trim(name)) BETWEEN 1 AND 100),
    distance_pc numeric CHECK (distance_pc > 0)
);

CREATE TABLE catalog.methods (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE
);

CREATE TABLE catalog.observatories (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE
);

CREATE TABLE catalog.planets (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE CHECK (length(trim(name)) BETWEEN 1 AND 100),
    star_id integer NOT NULL REFERENCES catalog.stars(id),
    method_id integer NOT NULL REFERENCES catalog.methods(id),
    observatory_id integer REFERENCES catalog.observatories(id),
    mass numeric CHECK (mass > 0),
    radius numeric CHECK (radius > 0),
    discovery_year integer NOT NULL CHECK (discovery_year BETWEEN 1988 AND 2100)
);

CREATE TABLE catalog.habitability (
    planet_id integer PRIMARY KEY REFERENCES catalog.planets(id) ON DELETE CASCADE,
    in_zone boolean NOT NULL,
    equilibrium_k numeric CHECK (equilibrium_k > 0)
);

CREATE INDEX ON catalog.planets(star_id);
CREATE INDEX ON catalog.planets(method_id);
CREATE INDEX ON catalog.planets(observatory_id);

CREATE VIEW catalog.assessment AS
SELECT
    p.id,
    p.name,
    h.in_zone,
    h.equilibrium_k,
    CASE
        WHEN h.planet_id IS NULL
            OR p.radius IS NULL
            OR h.equilibrium_k IS NULL
        THEN NULL
        ELSE (
            CASE
                WHEN h.in_zone THEN 40
                ELSE 0
            END
            + CASE
                WHEN p.radius BETWEEN 0.8 AND 1.8 THEN 30
                ELSE 0
            END
            + CASE
                WHEN h.equilibrium_k BETWEEN 200 AND 320 THEN 30
                ELSE 0
            END
        )
    END AS score
FROM catalog.planets p
LEFT JOIN catalog.habitability h ON h.planet_id = p.id;

COMMIT;
