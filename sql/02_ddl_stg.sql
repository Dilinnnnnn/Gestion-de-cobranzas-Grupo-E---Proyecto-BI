-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 02: DDL del esquema de staging (stg)
-- Ejecutar conectado a dw_cobranza. El script es repetible: elimina y
-- vuelve a crear el esquema completo.
--
-- Reglas aplicadas:
--   * Solo se cargan registros con deleted_at IS NULL (filtro en el ETL).
--   * Cliente se guarda anonimizado: cedula_hash (SHA-256 + sal) y
--     cliente_anonimo. No se guarda cedula, nombres, telefono, email ni
--     direccion.
--   * correo no guarda emisor ni receptor. Observacion no guarda descripcion.
-- ============================================================================

SET client_encoding TO 'UTF8';

DROP SCHEMA IF EXISTS stg CASCADE;
CREATE SCHEMA stg;

-- ---------------------------------------------------------------------------
-- stg_empresa
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_empresa (
    id_empresa   integer      NOT NULL,
    nombre       varchar(150) NOT NULL,
    ruc          varchar(13)  NOT NULL,
    fecha_carga  timestamp    NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_empresa PRIMARY KEY (id_empresa)
);

-- ---------------------------------------------------------------------------
-- stg_cliente (anonimizado)
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_cliente (
    id_cliente       integer     NOT NULL,
    cedula_hash      char(64)    NOT NULL,
    cliente_anonimo  varchar(50) NOT NULL,
    id_empresa       integer     NOT NULL,
    fecha_carga      timestamp   NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_cliente PRIMARY KEY (id_cliente)
);

CREATE INDEX ix_stg_cliente_empresa ON stg.stg_cliente (id_empresa);

-- ---------------------------------------------------------------------------
-- stg_honorario
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_honorario (
    id_honorario       integer       NOT NULL,
    monto_total        numeric(12,2) NOT NULL,
    saldo              numeric(12,2) NOT NULL,
    fecha_inicio       date          NOT NULL,
    fecha_vencimiento  date          NOT NULL,
    estado             varchar(30)   NOT NULL,
    id_cliente         integer       NOT NULL,
    fecha_carga        timestamp     NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_honorario PRIMARY KEY (id_honorario)
);

CREATE INDEX ix_stg_honorario_cliente ON stg.stg_honorario (id_cliente);

-- ---------------------------------------------------------------------------
-- stg_pago
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_pago (
    id_pago       integer       NOT NULL,
    monto         numeric(12,2) NOT NULL,
    fecha         date          NOT NULL,
    metodo        varchar(30)   NOT NULL,
    id_honorario  integer       NOT NULL,
    fecha_carga   timestamp     NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_pago PRIMARY KEY (id_pago)
);

CREATE INDEX ix_stg_pago_honorario ON stg.stg_pago (id_honorario);

-- ---------------------------------------------------------------------------
-- stg_llamada
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_llamada (
    id_llamada   integer     NOT NULL,
    fecha        timestamp   NOT NULL,
    resultado    varchar(50) NOT NULL,
    id_cliente   integer     NOT NULL,
    fecha_carga  timestamp   NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_llamada PRIMARY KEY (id_llamada)
);

CREATE INDEX ix_stg_llamada_cliente ON stg.stg_llamada (id_cliente);

-- ---------------------------------------------------------------------------
-- stg_correo
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_correo (
    id_correo    integer   NOT NULL,
    fecha        timestamp NOT NULL,
    id_cliente   integer   NOT NULL,
    fecha_carga  timestamp NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_correo PRIMARY KEY (id_correo)
);

CREATE INDEX ix_stg_correo_cliente ON stg.stg_correo (id_cliente);

-- ---------------------------------------------------------------------------
-- stg_observacion
-- ---------------------------------------------------------------------------
CREATE TABLE stg.stg_observacion (
    id_observacion  integer   NOT NULL,
    fecha           timestamp NOT NULL,
    id_cliente      integer   NOT NULL,
    fecha_carga     timestamp NOT NULL DEFAULT now(),
    CONSTRAINT pk_stg_observacion PRIMARY KEY (id_observacion)
);

CREATE INDEX ix_stg_observacion_cliente ON stg.stg_observacion (id_cliente);
