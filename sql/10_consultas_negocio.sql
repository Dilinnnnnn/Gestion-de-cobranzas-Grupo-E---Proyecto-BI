-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 10: consultas de negocio (P1 a P4)
-- Ejecutar conectado a dw_cobranza.
-- Fecha de corte del analisis: 2026-11-21
-- ============================================================================

SET client_encoding TO 'UTF8';

-- ===========================================================================
-- P1. Concentracion de deuda por empresa
-- ¿Cuanto monto se entrego y cuanto sigue pendiente por empresa?
-- ===========================================================================
SELECT e.nombre                                        AS empresa,
       COUNT(*)                                        AS honorarios,
       SUM(h.monto_total)                              AS monto_inicial,
       SUM(h.saldo)                                    AS saldo_pendiente,
       SUM(h.monto_recuperado)                         AS recaudado,
       ROUND(100.0 * SUM(h.saldo) / SUM(SUM(h.saldo)) OVER (), 2) AS pct_saldo
FROM dw.hecho_honorario h
JOIN dw.dim_empresa e USING (sk_empresa)
GROUP BY e.nombre
ORDER BY saldo_pendiente DESC;

-- ===========================================================================
-- P2. Antiguedad de la cartera (aging) a la fecha de corte
-- Solo honorarios con saldo mayor a 0; los pagados se muestran aparte.
-- ===========================================================================
SELECT r.rango,
       COUNT(*)                     AS honorarios,
       SUM(h.saldo)                 AS saldo_pendiente,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_honorarios,
       ROUND(100.0 * SUM(h.saldo) / SUM(SUM(h.saldo)) OVER (), 2) AS pct_saldo
FROM dw.hecho_honorario h
JOIN dw.dim_rango_aging r USING (sk_rango_aging)
GROUP BY r.rango, r.orden
ORDER BY r.orden;

-- ===========================================================================
-- P3. Flujo de recaudacion mensual por metodo de pago
-- ===========================================================================
SELECT t.anio_mes                      AS mes,
       m.metodo,
       COUNT(*)                        AS pagos,
       SUM(p.monto)                    AS recaudo
FROM dw.hecho_pago p
JOIN dw.dim_tiempo t       USING (sk_tiempo)
JOIN dw.dim_metodo_pago m  USING (sk_metodo)
GROUP BY t.anio_mes, m.metodo
ORDER BY t.anio_mes, m.metodo;

-- Total mensual (para la linea de recaudo del dashboard)
SELECT t.anio_mes AS mes,
       COUNT(*)   AS pagos,
       SUM(p.monto) AS recaudo
FROM dw.hecho_pago p
JOIN dw.dim_tiempo t USING (sk_tiempo)
GROUP BY t.anio_mes
ORDER BY t.anio_mes;

-- ===========================================================================
-- P4. Efectividad de la gestion operativa, por cliente y mes
-- Compara gestiones (llamadas, correos, observaciones) con el recaudo.
-- No implica causalidad: es una comparacion descriptiva.
-- ===========================================================================
WITH gestion AS (
    SELECT g.sk_cliente,
           t.anio_mes,
           COUNT(*) FILTER (WHERE ta.tipo = 'Llamada')     AS llamadas,
           COUNT(*) FILTER (WHERE ta.tipo = 'Correo')      AS correos,
           COUNT(*) FILTER (WHERE ta.tipo = 'Observación') AS observaciones
    FROM dw.hecho_gestion g
    JOIN dw.dim_tiempo t         USING (sk_tiempo)
    JOIN dw.dim_tipo_actividad ta USING (sk_tipo_actividad)
    GROUP BY g.sk_cliente, t.anio_mes
), pagos AS (
    SELECT p.sk_cliente,
           t.anio_mes,
           SUM(p.monto) AS recaudo
    FROM dw.hecho_pago p
    JOIN dw.dim_tiempo t USING (sk_tiempo)
    GROUP BY p.sk_cliente, t.anio_mes
)
SELECT COALESCE(g.sk_cliente, p.sk_cliente) AS sk_cliente,
       c.cliente_anonimo,
       e.nombre                             AS empresa,
       COALESCE(g.anio_mes, p.anio_mes)     AS mes,
       COALESCE(g.llamadas, 0)              AS llamadas,
       COALESCE(g.correos, 0)               AS correos,
       COALESCE(g.observaciones, 0)         AS observaciones,
       (COALESCE(g.llamadas,0) + COALESCE(g.correos,0) + COALESCE(g.observaciones,0)) AS gestiones,
       COALESCE(p.recaudo, 0)               AS recaudo
FROM gestion g
FULL JOIN pagos p
       ON g.sk_cliente = p.sk_cliente
      AND g.anio_mes  = p.anio_mes
JOIN dw.dim_cliente c ON c.sk_cliente = COALESCE(g.sk_cliente, p.sk_cliente)
LEFT JOIN (
    SELECT DISTINCT sk_cliente, sk_empresa FROM dw.hecho_honorario
) he ON he.sk_cliente = c.sk_cliente
LEFT JOIN dw.dim_empresa e ON e.sk_empresa = he.sk_empresa
ORDER BY mes, sk_cliente;

-- ===========================================================================
-- P4b. Vista agregada por mes: gestiones totales vs recaudo total
-- (la que se usa en el grafico combinado del dashboard)
-- ===========================================================================
WITH gestion AS (
    SELECT t.anio_mes,
           COUNT(*) FILTER (WHERE ta.tipo = 'Llamada')     AS llamadas,
           COUNT(*) FILTER (WHERE ta.tipo = 'Correo')      AS correos,
           COUNT(*) FILTER (WHERE ta.tipo = 'Observación') AS observaciones
    FROM dw.hecho_gestion g
    JOIN dw.dim_tiempo t         USING (sk_tiempo)
    JOIN dw.dim_tipo_actividad ta USING (sk_tipo_actividad)
    GROUP BY t.anio_mes
), pagos AS (
    SELECT t.anio_mes, SUM(p.monto) AS recaudo
    FROM dw.hecho_pago p
    JOIN dw.dim_tiempo t USING (sk_tiempo)
    GROUP BY t.anio_mes
)
SELECT COALESCE(g.anio_mes, p.anio_mes) AS mes,
       COALESCE(g.llamadas, 0)          AS llamadas,
       COALESCE(g.correos, 0)           AS correos,
       COALESCE(g.observaciones, 0)     AS observaciones,
       COALESCE(p.recaudo, 0)           AS recaudo
FROM gestion g
FULL JOIN pagos p USING (anio_mes)
ORDER BY mes;
