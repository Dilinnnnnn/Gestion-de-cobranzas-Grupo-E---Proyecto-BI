-- =====================================================================
-- 12_olap.sql
-- Operaciones OLAP sobre el modelo dimensional dw_cobranza.
-- Cada bloque demuestra una operación distinta y se puede ejecutar
-- por separado en psql o pgAdmin. Fecha de corte: 2026-11-21.
-- =====================================================================

SET search_path TO dw, public;

-- ---------------------------------------------------------------------
-- OLAP 1. DRILL-DOWN / ROLL-UP TEMPORAL
-- Jerarquía: año -> trimestre -> mes. El nivel más agregado (año) es el
-- roll-up; bajar a trimestre y mes es el drill-down.
-- ---------------------------------------------------------------------
WITH base AS (
    SELECT t.anio, t.trimestre, t.anio_mes, t.mes, p.monto
    FROM hecho_pago p
    JOIN dim_tiempo t USING (sk_tiempo)
)
SELECT '1. Año'       AS nivel,
       anio::text     AS periodo,
       SUM(monto)     AS recaudo,
       COUNT(*)       AS pagos
FROM base
GROUP BY anio
UNION ALL
SELECT '2. Trimestre',
       anio || '-T' || trimestre,
       SUM(monto),
       COUNT(*)
FROM base
GROUP BY anio, trimestre
UNION ALL
SELECT '3. Mes',
       anio_mes,
       SUM(monto),
       COUNT(*)
FROM base
GROUP BY anio, anio_mes, mes
ORDER BY nivel, periodo;

-- ---------------------------------------------------------------------
-- OLAP 2. SLICE / DICE + CUBE
-- Slice: solo el año 2026 (se descarta 2025).
-- Dice: se cruzan empresa y método de pago.
-- CUBE agrega los subtotales por empresa, por método y el total general.
-- ---------------------------------------------------------------------
SELECT COALESCE(e.nombre, '(Todas las empresas)') AS empresa,
       COALESCE(m.metodo, '(Todos los métodos)')  AS metodo,
       SUM(p.monto)                               AS recaudo,
       COUNT(*)                                   AS pagos
FROM hecho_pago p
JOIN dim_empresa e      USING (sk_empresa)
JOIN dim_metodo_pago m  USING (sk_metodo)
JOIN dim_tiempo t       USING (sk_tiempo)
WHERE t.anio = 2026
GROUP BY CUBE (e.nombre, m.metodo)
ORDER BY e.nombre NULLS LAST, m.metodo NULLS LAST;

-- ---------------------------------------------------------------------
-- OLAP 3. PIVOT EMPRESA x RANGO DE AGING
-- Con agregación condicional se convierte el rango de aging (filas)
-- en columnas. Solo honorarios con saldo > 0.
-- ---------------------------------------------------------------------
SELECT e.nombre AS empresa,
       COUNT(*) FILTER (WHERE h.sk_rango_aging = 2) AS al_dia_n,
       COUNT(*) FILTER (WHERE h.sk_rango_aging = 3) AS d1_30_n,
       COUNT(*) FILTER (WHERE h.sk_rango_aging = 4) AS d31_60_n,
       COUNT(*) FILTER (WHERE h.sk_rango_aging = 5) AS mas_60_n,
       SUM(h.saldo) FILTER (WHERE h.sk_rango_aging = 2) AS al_dia_saldo,
       SUM(h.saldo) FILTER (WHERE h.sk_rango_aging = 3) AS d1_30_saldo,
       SUM(h.saldo) FILTER (WHERE h.sk_rango_aging = 4) AS d31_60_saldo,
       SUM(h.saldo) FILTER (WHERE h.sk_rango_aging = 5) AS mas_60_saldo,
       SUM(h.saldo) AS saldo_total
FROM hecho_honorario h
JOIN dim_empresa e USING (sk_empresa)
WHERE h.saldo > 0
GROUP BY e.nombre
ORDER BY saldo_total DESC;

-- ---------------------------------------------------------------------
-- OLAP 4. DRILL-DOWN EMPRESA -> CLIENTE (cartera > 60 días)
-- Se baja al detalle de los clientes de la empresa con mayor saldo
-- vencido. El LIMIT 10 es solo para que la salida sea legible en clase.
-- ---------------------------------------------------------------------
SELECT e.nombre            AS empresa,
       c.cliente_anonimo   AS cliente,
       COUNT(*)            AS honorarios,
       SUM(h.saldo)        AS saldo_mas_60,
       MAX(h.dias_atraso)  AS dias_atraso_max
FROM hecho_honorario h
JOIN dim_empresa e USING (sk_empresa)
JOIN dim_cliente c USING (sk_cliente)
WHERE h.sk_rango_aging = 5
  AND e.nombre = 'EMPRESA DEMO 4'
GROUP BY e.nombre, c.cliente_anonimo
ORDER BY saldo_mas_60 DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- OLAP 5. ROLL-UP EMPRESA -> CLIENTE CON SUBTOTALES (GROUPING SETS)
-- Muestra el subtotal por empresa y el detalle por cliente para la
-- cartera vencida a más de 60 días, con las filas de subtotal marcadas.
-- ---------------------------------------------------------------------
SELECT CASE WHEN GROUPING(e.nombre) = 0 THEN e.nombre ELSE 'TOTAL GENERAL' END AS empresa,
       CASE WHEN GROUPING(c.cliente_anonimo) = 0 THEN c.cliente_anonimo
            WHEN GROUPING(e.nombre) = 0 THEN '(subtotal empresa)'
            ELSE '(total)' END AS cliente,
       COUNT(*)     AS honorarios,
       SUM(h.saldo) AS saldo
FROM hecho_honorario h
JOIN dim_empresa e USING (sk_empresa)
JOIN dim_cliente c USING (sk_cliente)
WHERE h.sk_rango_aging = 5
GROUP BY GROUPING SETS ((e.nombre, c.cliente_anonimo), (e.nombre), ())
ORDER BY e.nombre NULLS LAST, GROUPING(c.cliente_anonimo) DESC, saldo DESC;
