-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 04: poblado de dim_tiempo
-- Rango: 2025-12-01 a 2026-12-31 (cubre fechas de origen y fecha de corte)
-- Ejecutar conectado a dw_cobranza. Repetible: vacia la tabla antes de cargar.
-- ============================================================================

SET client_encoding TO 'UTF8';

-- Se usa UPSERT para que el script sea repetible sin destruir los hechos.
INSERT INTO dw.dim_tiempo (
    sk_tiempo, fecha, anio, trimestre, mes, nombre_mes,
    dia, dia_semana, nombre_dia, anio_mes, es_fin_semana
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::integer,
    d::date,
    EXTRACT(YEAR    FROM d)::smallint,
    EXTRACT(QUARTER FROM d)::smallint,
    EXTRACT(MONTH   FROM d)::smallint,
    (ARRAY['Enero','Febrero','Marzo','Abril','Mayo','Junio',
           'Julio','Agosto','Septiembre','Octubre','Noviembre','Diciembre']
    )[EXTRACT(MONTH FROM d)::integer],
    EXTRACT(DAY     FROM d)::smallint,
    EXTRACT(ISODOW  FROM d)::smallint,
    (ARRAY['Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo']
    )[EXTRACT(ISODOW FROM d)::integer],
    TO_CHAR(d, 'YYYY-MM'),
    EXTRACT(ISODOW FROM d) IN (6, 7)
FROM generate_series(
         DATE '2025-12-01',
         DATE '2026-12-31',
         INTERVAL '1 day'
     ) AS g(d)
ON CONFLICT (sk_tiempo) DO UPDATE
    SET fecha         = EXCLUDED.fecha,
        anio          = EXCLUDED.anio,
        trimestre     = EXCLUDED.trimestre,
        mes           = EXCLUDED.mes,
        nombre_mes    = EXCLUDED.nombre_mes,
        dia           = EXCLUDED.dia,
        dia_semana    = EXCLUDED.dia_semana,
        nombre_dia    = EXCLUDED.nombre_dia,
        anio_mes      = EXCLUDED.anio_mes,
        es_fin_semana = EXCLUDED.es_fin_semana;

-- Control: 396 dias (31 de diciembre de 2025 + 365 de 2026)
SELECT COUNT(*) AS dias_cargados,
       MIN(fecha) AS fecha_min,
       MAX(fecha) AS fecha_max
FROM dw.dim_tiempo;
