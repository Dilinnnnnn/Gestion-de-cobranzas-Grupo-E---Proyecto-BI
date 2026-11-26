-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 01: base de datos y esquemas
-- Motor: PostgreSQL 13+
--
-- Uso (psql):
--   psql -U postgres -h localhost -f sql/01_esquemas.sql
--   (debe ejecutarse conectado a la base "postgres")
--
-- Si usas pgAdmin: ejecuta la PARTE A conectado a "postgres",
-- luego cambia de base a "dw_cobranza" y ejecuta la PARTE B.
-- ============================================================================

SET client_encoding TO 'UTF8';

-- ============================ PARTE A ======================================
-- Base de datos del Data Warehouse
DROP DATABASE IF EXISTS dw_cobranza WITH (FORCE);
CREATE DATABASE dw_cobranza
    WITH ENCODING  'UTF8'
         LC_COLLATE 'C'
         LC_CTYPE   'C'
         TEMPLATE   template0;

-- ============================ PARTE B ======================================
-- Esquemas de trabajo (requiere estar conectado a dw_cobranza)
\connect dw_cobranza

CREATE SCHEMA stg;
CREATE SCHEMA dw;

COMMENT ON SCHEMA stg IS 'Staging: copia limpia y anonimizada del CRM (MySQL)';
COMMENT ON SCHEMA dw  IS 'Data Warehouse: modelo dimensional en constelacion de hechos';
