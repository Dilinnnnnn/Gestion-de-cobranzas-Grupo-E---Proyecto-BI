-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 03: DDL del Data Warehouse (esquema dw)
-- Modelo: constelacion de hechos (3 hechos + 8 dimensiones compartidas)
-- Ejecutar conectado a dw_cobranza. El script es repetible.
--
-- Nota de diseno: las tablas de hechos NO se relacionan entre si. Se
-- combinan a traves de dim_cliente, dim_empresa y dim_tiempo.
-- ============================================================================

SET client_encoding TO 'UTF8';

DROP SCHEMA IF EXISTS dw CASCADE;
CREATE SCHEMA dw;

-- ===========================================================================
-- DIMENSIONES
-- ===========================================================================

-- ---------------------------------------------------------------------------
-- dim_tiempo (se puebla en 04_dim_tiempo.sql)
-- ---------------------------------------------------------------------------
CREATE TABLE dw.dim_tiempo (
    sk_tiempo      integer      NOT NULL,             -- YYYYMMDD
    fecha          date         NOT NULL,
    anio           smallint     NOT NULL,
    trimestre      smallint     NOT NULL,
    mes            smallint     NOT NULL,
    nombre_mes     varchar(20)  NOT NULL,
    dia            smallint     NOT NULL,
    dia_semana     smallint     NOT NULL,             -- ISO: 1=lunes ... 7=domingo
    nombre_dia     varchar(15)  NOT NULL,
    anio_mes       varchar(7)   NOT NULL,             -- 'YYYY-MM'
    es_fin_semana  boolean      NOT NULL,
    CONSTRAINT pk_dim_tiempo PRIMARY KEY (sk_tiempo),
    CONSTRAINT uq_dim_tiempo_fecha UNIQUE (fecha)
);

CREATE INDEX ix_dim_tiempo_anio_mes ON dw.dim_tiempo (anio_mes);

-- ---------------------------------------------------------------------------
-- dim_empresa
-- ---------------------------------------------------------------------------
CREATE TABLE dw.dim_empresa (
    sk_empresa         integer      NOT NULL GENERATED ALWAYS AS IDENTITY,
    id_empresa_origen  integer      NOT NULL,
    nombre             varchar(150) NOT NULL,
    ruc                varchar(13)  NOT NULL,
    CONSTRAINT pk_dim_empresa PRIMARY KEY (sk_empresa),
    CONSTRAINT uq_dim_empresa_origen UNIQUE (id_empresa_origen)
);

-- ---------------------------------------------------------------------------
-- dim_cliente (anonimizada)
-- ---------------------------------------------------------------------------
CREATE TABLE dw.dim_cliente (
    sk_cliente          integer     NOT NULL GENERATED ALWAYS AS IDENTITY,
    id_cliente_origen   integer     NOT NULL,
    cliente_anonimo     varchar(50) NOT NULL,
    cedula_hash         char(64)    NOT NULL,
    CONSTRAINT pk_dim_cliente PRIMARY KEY (sk_cliente),
    CONSTRAINT uq_dim_cliente_origen UNIQUE (id_cliente_origen)
);

-- ---------------------------------------------------------------------------
-- Dimensiones estaticas (se pueblan en 05_dims_estaticas.sql)
-- ---------------------------------------------------------------------------
CREATE TABLE dw.dim_estado_honorario (
    sk_estado  smallint    NOT NULL,
    estado     varchar(30) NOT NULL,
    CONSTRAINT pk_dim_estado PRIMARY KEY (sk_estado),
    CONSTRAINT uq_dim_estado UNIQUE (estado)
);

CREATE TABLE dw.dim_metodo_pago (
    sk_metodo  smallint    NOT NULL,
    metodo     varchar(30) NOT NULL,
    CONSTRAINT pk_dim_metodo PRIMARY KEY (sk_metodo),
    CONSTRAINT uq_dim_metodo UNIQUE (metodo)
);

CREATE TABLE dw.dim_rango_aging (
    sk_rango_aging  smallint    NOT NULL,
    rango           varchar(30) NOT NULL,
    orden           smallint    NOT NULL,
    CONSTRAINT pk_dim_rango_aging PRIMARY KEY (sk_rango_aging),
    CONSTRAINT uq_dim_rango_aging UNIQUE (rango)
);

CREATE TABLE dw.dim_tipo_actividad (
    sk_tipo_actividad  smallint    NOT NULL,
    tipo               varchar(20) NOT NULL,
    CONSTRAINT pk_dim_tipo_actividad PRIMARY KEY (sk_tipo_actividad),
    CONSTRAINT uq_dim_tipo_actividad UNIQUE (tipo)
);

CREATE TABLE dw.dim_resultado_llamada (
    sk_resultado  smallint    NOT NULL,
    resultado     varchar(50) NOT NULL,
    CONSTRAINT pk_dim_resultado PRIMARY KEY (sk_resultado),
    CONSTRAINT uq_dim_resultado UNIQUE (resultado)
);

-- ===========================================================================
-- TABLAS DE HECHOS
-- ===========================================================================

-- ---------------------------------------------------------------------------
-- hecho_honorario: un honorario a la fecha de corte
-- ---------------------------------------------------------------------------
CREATE TABLE dw.hecho_honorario (
    id_honorario        integer       NOT NULL,
    sk_cliente          integer       NOT NULL,
    sk_empresa          integer       NOT NULL,
    sk_tiempo_inicio    integer       NOT NULL,
    sk_tiempo_vencimiento integer     NOT NULL,
    sk_estado           smallint      NOT NULL,
    sk_rango_aging      smallint      NOT NULL,
    monto_total         numeric(12,2) NOT NULL,
    saldo               numeric(12,2) NOT NULL,
    monto_recuperado    numeric(12,2) NOT NULL,
    dias_atraso         integer,                        -- NULL si saldo = 0
    fecha_corte         date          NOT NULL,
    CONSTRAINT pk_hecho_honorario PRIMARY KEY (id_honorario),
    CONSTRAINT fk_hecho_hon_cliente   FOREIGN KEY (sk_cliente)            REFERENCES dw.dim_cliente (sk_cliente),
    CONSTRAINT fk_hecho_hon_empresa   FOREIGN KEY (sk_empresa)            REFERENCES dw.dim_empresa (sk_empresa),
    CONSTRAINT fk_hecho_hon_t_ini     FOREIGN KEY (sk_tiempo_inicio)      REFERENCES dw.dim_tiempo (sk_tiempo),
    CONSTRAINT fk_hecho_hon_t_ven     FOREIGN KEY (sk_tiempo_vencimiento) REFERENCES dw.dim_tiempo (sk_tiempo),
    CONSTRAINT fk_hecho_hon_estado    FOREIGN KEY (sk_estado)             REFERENCES dw.dim_estado_honorario (sk_estado),
    CONSTRAINT fk_hecho_hon_aging     FOREIGN KEY (sk_rango_aging)        REFERENCES dw.dim_rango_aging (sk_rango_aging),
    CONSTRAINT ck_hecho_hon_saldo CHECK (saldo >= 0 AND monto_total >= 0),
    CONSTRAINT ck_hecho_hon_dias  CHECK (dias_atraso IS NULL OR saldo > 0)
);

CREATE INDEX ix_hecho_hon_cliente   ON dw.hecho_honorario (sk_cliente);
CREATE INDEX ix_hecho_hon_empresa   ON dw.hecho_honorario (sk_empresa);
CREATE INDEX ix_hecho_hon_t_ini     ON dw.hecho_honorario (sk_tiempo_inicio);
CREATE INDEX ix_hecho_hon_t_ven     ON dw.hecho_honorario (sk_tiempo_vencimiento);
CREATE INDEX ix_hecho_hon_estado    ON dw.hecho_honorario (sk_estado);
CREATE INDEX ix_hecho_hon_aging     ON dw.hecho_honorario (sk_rango_aging);

-- ---------------------------------------------------------------------------
-- hecho_pago: un pago recibido
-- ---------------------------------------------------------------------------
CREATE TABLE dw.hecho_pago (
    id_pago       integer       NOT NULL,
    id_honorario  integer       NOT NULL,               -- clave degenerada
    sk_cliente    integer       NOT NULL,
    sk_empresa    integer       NOT NULL,
    sk_tiempo     integer       NOT NULL,
    sk_metodo     smallint      NOT NULL,
    monto         numeric(12,2) NOT NULL,
    CONSTRAINT pk_hecho_pago PRIMARY KEY (id_pago),
    CONSTRAINT fk_hecho_pago_cliente  FOREIGN KEY (sk_cliente)  REFERENCES dw.dim_cliente (sk_cliente),
    CONSTRAINT fk_hecho_pago_empresa  FOREIGN KEY (sk_empresa)  REFERENCES dw.dim_empresa (sk_empresa),
    CONSTRAINT fk_hecho_pago_tiempo   FOREIGN KEY (sk_tiempo)   REFERENCES dw.dim_tiempo (sk_tiempo),
    CONSTRAINT fk_hecho_pago_metodo   FOREIGN KEY (sk_metodo)   REFERENCES dw.dim_metodo_pago (sk_metodo),
    CONSTRAINT ck_hecho_pago_monto CHECK (monto > 0)
);

CREATE INDEX ix_hecho_pago_cliente ON dw.hecho_pago (sk_cliente);
CREATE INDEX ix_hecho_pago_empresa ON dw.hecho_pago (sk_empresa);
CREATE INDEX ix_hecho_pago_tiempo  ON dw.hecho_pago (sk_tiempo);
CREATE INDEX ix_hecho_pago_metodo  ON dw.hecho_pago (sk_metodo);
CREATE INDEX ix_hecho_pago_hon     ON dw.hecho_pago (id_honorario);

-- ---------------------------------------------------------------------------
-- hecho_gestion: una actividad de cobranza (llamada, correo u observacion)
-- ---------------------------------------------------------------------------
CREATE TABLE dw.hecho_gestion (
    sk_gestion          bigint   NOT NULL GENERATED ALWAYS AS IDENTITY,
    id_origen           integer  NOT NULL,             -- id_llamada / id_correo / id_observacion
    sk_tipo_actividad   smallint NOT NULL,
    sk_cliente          integer  NOT NULL,
    sk_empresa          integer  NOT NULL,
    sk_tiempo           integer  NOT NULL,
    sk_resultado        smallint NOT NULL,
    cantidad            smallint NOT NULL DEFAULT 1,
    CONSTRAINT pk_hecho_gestion PRIMARY KEY (sk_gestion),
    CONSTRAINT uq_hecho_gestion_origen UNIQUE (sk_tipo_actividad, id_origen),
    CONSTRAINT fk_hecho_ges_tipo      FOREIGN KEY (sk_tipo_actividad) REFERENCES dw.dim_tipo_actividad (sk_tipo_actividad),
    CONSTRAINT fk_hecho_ges_cliente   FOREIGN KEY (sk_cliente)        REFERENCES dw.dim_cliente (sk_cliente),
    CONSTRAINT fk_hecho_ges_empresa   FOREIGN KEY (sk_empresa)        REFERENCES dw.dim_empresa (sk_empresa),
    CONSTRAINT fk_hecho_ges_tiempo    FOREIGN KEY (sk_tiempo)         REFERENCES dw.dim_tiempo (sk_tiempo),
    CONSTRAINT fk_hecho_ges_resultado FOREIGN KEY (sk_resultado)      REFERENCES dw.dim_resultado_llamada (sk_resultado),
    CONSTRAINT ck_hecho_ges_cantidad CHECK (cantidad > 0)
);

CREATE INDEX ix_hecho_ges_tipo    ON dw.hecho_gestion (sk_tipo_actividad);
CREATE INDEX ix_hecho_ges_cliente ON dw.hecho_gestion (sk_cliente);
CREATE INDEX ix_hecho_ges_empresa ON dw.hecho_gestion (sk_empresa);
CREATE INDEX ix_hecho_ges_tiempo  ON dw.hecho_gestion (sk_tiempo);
CREATE INDEX ix_hecho_ges_result  ON dw.hecho_gestion (sk_resultado);
