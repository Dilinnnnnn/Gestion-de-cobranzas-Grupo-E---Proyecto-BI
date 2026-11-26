-- 11_conversion_llamadas.sql
-- Pregunta 4 (complemento): ¿qué resultados de llamada se asocian con un pago?
-- Definición: una llamada "convierte" si el cliente tuvo al menos un pago en el MISMO mes de la llamada.
-- Es una asociación, no prueba causalidad (el pago pudo ocurrir antes de la llamada dentro del mes).

CREATE OR REPLACE VIEW dw.vw_conversion_llamadas AS
WITH llamadas AS (
    SELECT g.sk_cliente, t.anio_mes, r.resultado, COUNT(*) AS n_llamadas
    FROM dw.hecho_gestion g
    JOIN dw.dim_tiempo t            ON t.sk_tiempo = g.sk_tiempo
    JOIN dw.dim_tipo_actividad ta   ON ta.sk_tipo_actividad = g.sk_tipo_actividad
    JOIN dw.dim_resultado_llamada r ON r.sk_resultado = g.sk_resultado
    WHERE ta.tipo = 'Llamada'
    GROUP BY g.sk_cliente, t.anio_mes, r.resultado
), pagos AS (
    SELECT p.sk_cliente, t.anio_mes, SUM(p.monto) AS recaudo
    FROM dw.hecho_pago p
    JOIN dw.dim_tiempo t ON t.sk_tiempo = p.sk_tiempo
    GROUP BY p.sk_cliente, t.anio_mes
)
SELECT l.resultado,
       SUM(l.n_llamadas)                                                      AS llamadas,
       COALESCE(SUM(l.n_llamadas) FILTER (WHERE p.recaudo > 0), 0)            AS llamadas_con_pago_mismo_mes,
       ROUND(100.0 * COALESCE(SUM(l.n_llamadas) FILTER (WHERE p.recaudo > 0), 0)
                   / SUM(l.n_llamadas), 1)                                    AS pct_con_pago_mismo_mes
FROM llamadas l
LEFT JOIN pagos p ON p.sk_cliente = l.sk_cliente AND p.anio_mes = l.anio_mes
GROUP BY l.resultado;

SELECT * FROM dw.vw_conversion_llamadas ORDER BY pct_con_pago_mismo_mes DESC;
-- Resultado esperado (verificado contra el dump de origen):
--   Solicita informacion 39 -> 89,7 % | Contactado 131 -> 58,0 % | Promesa de pago 122 -> 56,6 %
--   No contesta 94 -> 29,8 %          | Solicita nueva llamada 89 -> 28,1 %
