-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 06: validaciones de carga del Data Warehouse
-- Ejecutar conectado a dw_cobranza DESPUES del ETL.
-- Cada fila devuelve OK o FALLA. La carga se considera correcta cuando
-- todas las filas dicen OK.
-- ============================================================================

SET client_encoding TO 'UTF8';

WITH control AS (

    -- 1) Volumen de cada tabla de hechos (origen filtrado por deleted_at)
    SELECT 'Honorarios cargados'          AS validacion,
           160::numeric                   AS esperado,
           (SELECT COUNT(*) FROM dw.hecho_honorario)::numeric AS obtenido
    UNION ALL
    SELECT 'Pagos cargados', 213, (SELECT COUNT(*) FROM dw.hecho_pago)
    UNION ALL
    SELECT 'Gestiones cargadas', 688, (SELECT COUNT(*) FROM dw.hecho_gestion)
    UNION ALL
    SELECT '  - Llamadas', 475,
           (SELECT COUNT(*) FROM dw.hecho_gestion g
              JOIN dw.dim_tipo_actividad t USING (sk_tipo_actividad)
             WHERE t.tipo = 'Llamada')
    UNION ALL
    SELECT '  - Correos', 53,
           (SELECT COUNT(*) FROM dw.hecho_gestion g
              JOIN dw.dim_tipo_actividad t USING (sk_tipo_actividad)
             WHERE t.tipo = 'Correo')
    UNION ALL
    SELECT '  - Observaciones', 160,
           (SELECT COUNT(*) FROM dw.hecho_gestion g
              JOIN dw.dim_tipo_actividad t USING (sk_tipo_actividad)
             WHERE t.tipo = 'Observación')

    -- 2) Cuadre financiero: pagos = monto recuperado
    UNION ALL
    SELECT 'Suma de pagos = monto recuperado',
           (SELECT SUM(monto_recuperado) FROM dw.hecho_honorario),
           (SELECT SUM(monto) FROM dw.hecho_pago)

    -- 3) Distribucion del aging a la fecha de corte
    UNION ALL
    SELECT 'Aging: más de 60 días', 92,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
              JOIN dw.dim_rango_aging r USING (sk_rango_aging)
             WHERE r.rango = 'Más de 60 días')
    UNION ALL
    SELECT 'Aging: 31-60 días', 9,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
              JOIN dw.dim_rango_aging r USING (sk_rango_aging)
             WHERE r.rango = '31-60 días')
    UNION ALL
    SELECT 'Aging: 1-30 días', 13,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
              JOIN dw.dim_rango_aging r USING (sk_rango_aging)
             WHERE r.rango = '1-30 días')
    UNION ALL
    SELECT 'Aging: al día', 8,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
              JOIN dw.dim_rango_aging r USING (sk_rango_aging)
             WHERE r.rango = 'Al día')
    UNION ALL
    SELECT 'Aging: pagado (sin saldo)', 38,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
              JOIN dw.dim_rango_aging r USING (sk_rango_aging)
             WHERE r.rango = 'Pagado (sin saldo)')

    -- 4) Integridad dimensional
    UNION ALL
    SELECT 'Fechas fuera de dim_tiempo', 0,
           (SELECT COUNT(*) FROM (
                SELECT sk_tiempo_inicio AS sk FROM dw.hecho_honorario
                UNION ALL SELECT sk_tiempo_vencimiento FROM dw.hecho_honorario
                UNION ALL SELECT sk_tiempo FROM dw.hecho_pago
                UNION ALL SELECT sk_tiempo FROM dw.hecho_gestion
            ) f
            LEFT JOIN dw.dim_tiempo t ON t.sk_tiempo = f.sk
            WHERE t.sk_tiempo IS NULL)
    UNION ALL
    SELECT 'Clientes sin dimensión', 0,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
             LEFT JOIN dw.dim_cliente c USING (sk_cliente)
            WHERE c.sk_cliente IS NULL)

    -- 5) Coherencia de estados y saldos
    UNION ALL
    SELECT 'Pagados con saldo distinto de 0', 0,
           (SELECT COUNT(*) FROM dw.hecho_honorario h
              JOIN dw.dim_estado_honorario e USING (sk_estado)
             WHERE e.estado = 'Pagado' AND h.saldo <> 0)
    UNION ALL
    SELECT 'Honorarios con saldo y sin días de atraso', 0,
           (SELECT COUNT(*) FROM dw.hecho_honorario
             WHERE saldo > 0 AND dias_atraso IS NULL)
)
SELECT validacion, esperado, obtenido,
       CASE WHEN esperado = obtenido THEN 'OK' ELSE 'FALLA' END AS estado
FROM control
ORDER BY
    CASE WHEN esperado = obtenido THEN 1 ELSE 0 END,   -- primero las fallas
    validacion;
