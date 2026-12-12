\set ON_ERROR_STOP on
-- Запуск от администратора в базе exoplanets. Роль создаётся отдельно.
BEGIN;
REVOKE ALL ON DATABASE exoplanets FROM PUBLIC;
GRANT CONNECT ON DATABASE exoplanets TO exoplanet_app;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA catalog FROM PUBLIC;
GRANT USAGE ON SCHEMA catalog TO exoplanet_app;
GRANT SELECT ON ALL TABLES IN SCHEMA catalog TO exoplanet_app;
GRANT INSERT, UPDATE, DELETE ON catalog.planets TO exoplanet_app;
GRANT INSERT, UPDATE ON catalog.habitability TO exoplanet_app;
GRANT USAGE ON SEQUENCE catalog.planets_id_seq TO exoplanet_app;
COMMIT;
