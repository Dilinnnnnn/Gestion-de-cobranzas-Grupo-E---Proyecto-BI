-- ============================================================================
-- Proyecto BI - Recuperacion de carteras vencidas
-- Script 05: poblado de dimensiones estaticas
-- Ejecutar conectado a dw_cobranza. Repetible.
--
-- Convencion: sk = 0 se reserva para "no aplica / desconocido" y evita
-- claves nulas en los hechos.
-- ============================================================================

SET client_encoding TO 'UTF8';

-- ---------------------------------------------------------------------------
-- dim_estado_honorario
-- ---------------------------------------------------------------------------
INSERT INTO dw.dim_estado_honorario (sk_estado, estado) VALUES
    (0, 'Desconocido'),
    (1, 'Pendiente'),
    (2, 'Parcial'),
    (3, 'Pagado')
ON CONFLICT (sk_estado) DO UPDATE SET estado = EXCLUDED.estado;

-- ---------------------------------------------------------------------------
-- dim_metodo_pago
-- ---------------------------------------------------------------------------
INSERT INTO dw.dim_metodo_pago (sk_metodo, metodo) VALUES
    (0, 'No especificado'),
    (1, 'Cheque'),
    (2, 'Efectivo'),
    (3, 'Transferencia')
ON CONFLICT (sk_metodo) DO UPDATE SET metodo = EXCLUDED.metodo;

-- ---------------------------------------------------------------------------
-- dim_rango_aging
-- Regla (fecha de corte, solo honorarios con saldo > 0):
--   Al dia       : fecha_vencimiento >= fecha_corte
--   1-30 dias    : dias_atraso entre 1 y 30
--   31-60 dias   : dias_atraso entre 31 y 60
--   Mas de 60    : dias_atraso > 60
--   Pagado       : saldo = 0 (queda fuera del analisis de aging)
-- ---------------------------------------------------------------------------
INSERT INTO dw.dim_rango_aging (sk_rango_aging, rango, orden) VALUES
    (0, 'Sin clasificar',      0),
    (1, 'Pagado (sin saldo)',  1),
    (2, 'Al día',              2),
    (3, '1-30 días',           3),
    (4, '31-60 días',          4),
    (5, 'Más de 60 días',      5)
ON CONFLICT (sk_rango_aging) DO UPDATE
    SET rango = EXCLUDED.rango, orden = EXCLUDED.orden;

-- ---------------------------------------------------------------------------
-- dim_tipo_actividad
-- ---------------------------------------------------------------------------
INSERT INTO dw.dim_tipo_actividad (sk_tipo_actividad, tipo) VALUES
    (1, 'Llamada'),
    (2, 'Correo'),
    (3, 'Observación')
ON CONFLICT (sk_tipo_actividad) DO UPDATE SET tipo = EXCLUDED.tipo;

-- ---------------------------------------------------------------------------
-- dim_resultado_llamada
-- Correos y observaciones usan sk_resultado = 0 ('No aplica').
-- ---------------------------------------------------------------------------
INSERT INTO dw.dim_resultado_llamada (sk_resultado, resultado) VALUES
    (0, 'No aplica'),
    (1, 'Contactado'),
    (2, 'Promesa de pago'),
    (3, 'No contesta'),
    (4, 'Solicita nueva llamada'),
    (5, 'Solicita informacion')
ON CONFLICT (sk_resultado) DO UPDATE SET resultado = EXCLUDED.resultado;

-- Control
SELECT 'estado_honorario' AS dimension, COUNT(*) AS filas FROM dw.dim_estado_honorario
UNION ALL SELECT 'metodo_pago',   COUNT(*) FROM dw.dim_metodo_pago
UNION ALL SELECT 'rango_aging',   COUNT(*) FROM dw.dim_rango_aging
UNION ALL SELECT 'tipo_actividad',COUNT(*) FROM dw.dim_tipo_actividad
UNION ALL SELECT 'resultado_llamada', COUNT(*) FROM dw.dim_resultado_llamada;
