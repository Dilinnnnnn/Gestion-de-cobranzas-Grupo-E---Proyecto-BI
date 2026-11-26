# Proyecto BI: Recuperación de carteras vencidas

## Escuela Politécnica Nacional, Facultad de Ingeniería de Sistemas

**Materia:** Business Intelligence

**Integrantes:** Javier Guallichico, Axel Manotoa, Dilan Real, Marco Ríos

**Fecha de entrega:** viernes 27/11/2026

---

## 1. Negocio, problema, fuentes de datos y preguntas de negocio

### 1.1 Negocio
Firma de abogados(ABMLAW)dedicada a recuperar carteras vencidas: deudas en mora que sus clientes le entregan para gestionar el cobro. Su CRM administra las carteras y el seguimiento; la base de datos de ese CRM es la fuente de datos del proyecto.

### 1.2 Problema
La firma necesita analizar su cartera para mejorar la cobranza: qué empresas concentran más deuda, qué tan antigua es, cuánto se recupera cada mes y por qué medios, y qué relación hay entre la gestión (llamadas, correos, observaciones) y los pagos.

### 1.3 Fuentes de datos
- **Origen:** base `abmlaw_db` (MySQL/MariaDB), dump `u898049063_abmlaw_db.sql`. (`EMPRESA DEMO 1..4`, `CLIENTE DEMO`), con borrado lógico (`deleted_at`).
- **Tablas usadas:** Empresa (4 filas), Cliente (80), Honorario (160), Pago (213), Llamada (475), Observacion (160), correo (53).
- **Tablas no usadas:** AuditoriaSistema, Usuario (contiene contraseñas, no se lee), Documento y RegistroAcceso (vacías) y las vistas `vw_*`.
- **Calidad (verificada):** para los 160 honorarios, `monto_total − saldo` es igual a la suma de sus pagos; los estados (Pendiente 33, Parcial 89, Pagado 38) son coherentes con el saldo; no hay pagos huérfanos.

### 1.4 Preguntas de negocio
1. **Concentración de deuda por empresa:** monto inicial, saldo pendiente y cantidad de honorarios por empresa.
2. **Antigüedad de cartera (aging):** distribución del saldo pendiente en al día, 1-30, 31-60 y más de 60 días de atraso.
3. **Flujo de recaudación:** monto recuperado cada mes y métodos de pago usados.
4. **Efectividad de la gestión:** relación entre llamadas, correos, observaciones y pagos, por cliente y mes.

---

## 2. Modelo dimensional y granularidad

### 2.1 Constelación de hechos
Hay tres procesos distintos (honorarios, pagos, gestión de cobranza) que comparten dimensiones (cliente, empresa, tiempo) pero tienen granularidades diferentes. Por eso se modelan como **3 tablas de hechos con 8 dimensiones compartidas**. Esquemas en PostgreSQL: `stg` (staging) y `dw` (modelo final), en la base `dw_cobranza`.

### 2.2 Tablas de hechos
| Tabla | Granularidad | Medidas / claves |
|---|---|---|
| `hecho_honorario` | Un honorario, a la fecha de corte | `monto_total`, `saldo`, `monto_recuperado` (= monto_total − saldo), `dias_atraso` (nulo si saldo = 0), `fecha_corte`; claves a cliente, empresa, estado, rango de aging y tiempo (inicio y vencimiento) |
| `hecho_pago` | Un pago | `monto`, `id_honorario` (dimensión degenerada); claves a cliente, empresa, tiempo y método de pago |
| `hecho_gestion` | Una actividad de cobranza (llamada, correo u observación) | `cantidad` = 1; claves a cliente, empresa, tiempo, tipo de actividad y resultado de llamada |

### 2.3 Dimensiones
| Dimensión | Contenido |
|---|---|
| `dim_tiempo` | 396 días, del 2025-12-01 al 2026-12-31 (generada con `generate_series`) |
| `dim_empresa` | 4 empresas |
| `dim_cliente` | 80 clientes anonimizados (`cliente_anonimo`, `cedula_hash`) |
| `dim_estado_honorario` | Desconocido (0), Pendiente, Parcial, Pagado |
| `dim_metodo_pago` | No especificado (0), Cheque, Efectivo, Transferencia |
| `dim_rango_aging` | Sin clasificar (0), Pagado (sin saldo), Al día, 1-30 días, 31-60 días, Más de 60 días |
| `dim_tipo_actividad` | Llamada, Correo, Observación |
| `dim_resultado_llamada` | No aplica (0), Contactado, Promesa de pago, No contesta, Solicita nueva llamada, Solicita informacion |

### 2.4 Decisiones de diseño
- **Fecha de corte: 21/11/2026**, el último registro de la base. Los saldos ya descuentan los pagos hasta esa fecha, por lo que un corte anterior mezclaría dos momentos distintos.
- **Aging:** solo para honorarios con saldo > 0. `dias_atraso = fecha_corte − fecha_vencimiento`; si es ≤ 0 el honorario está al día. Los honorarios con saldo 0 quedan en "Pagado (sin saldo)".
- **Los hechos no se relacionan entre sí.** Se combinan por `dim_cliente`, `dim_empresa` y `dim_tiempo`; por eso la pregunta 4 se analiza por cliente y mes y se interpreta como asociación, no como causalidad.
- **Miembros "desconocido"** (clave 0) en las dimensiones que lo necesitan, para no perder filas si falta un dato.
- `dim_tiempo` actúa en dos roles en `hecho_honorario` (fecha de inicio y de vencimiento).

---

## 3. Proceso ETL (Pentaho Data Integration 10.2)

### 3.1 Transformaciones (13) y Job
| Etapa | Transformaciones | Qué hacen |
|---|---|---|
| Limpieza | `00_limpieza` | Vacía las tablas de `stg` y `dw` para poder repetir la carga |
| Staging | `01_stg_empresa` a `07_stg_observacion` | Leen de MariaDB con `WHERE deleted_at IS NULL` y cargan a `stg` en PostgreSQL |
| Dimensiones | `08_dim_empresa`, `09_dim_cliente` | Cargan las dimensiones desde staging |
| Hechos | `10_hecho_honorario`, `11_hecho_pago`, `12_hecho_gestion` | Calculan las claves sustitutas y las medidas |

- **Enfoque:** en dimensiones y hechos la transformación se expresa en SQL dentro del paso *Table input* (JOIN con las dimensiones para resolver claves sustitutas, `CASE` para el aging) y se escribe con *Table output*. Es un enfoque ELT: la lógica vive en PostgreSQL y Pentaho orquesta la carga.
- **Job `job_carga_cobranza.kjb`:** ejecución lineal `Start → 00 → 01 … 12 → Fin correcto`. Las rutas son relativas al Job (`${Internal.Entry.Current.Directory}`), así que el Job y los `.ktr` deben estar en la misma carpeta (`etl/`).
- **Variables** (en `kettle.properties` de cada integrante, no se suben al repositorio): `ORIGEN_HOST/PORT/DB/USER/PASS`, `DW_HOST/PORT/DB/USER/PASS`, `FECHA_CORTE=2026-11-21` y `SAL_ANONIMIZACION`.

### 3.2 Anonimización
- `02_stg_cliente` solo extrae `cedula` e `id_empresa`: **nombres, teléfono, dirección y correo nunca salen del origen**. Tampoco se extraen `emisor` y `receptor` de `correo`, ni el texto de `Observacion`, ni la tabla `Usuario`.
- Un paso *Modified JavaScript Value* calcula el **hash SHA-256 de la cédula con sal** (`cedula_hash`) y un seudónimo `Cliente NNNN` (`cliente_anonimo`).

### 3.3 Validaciones
Después de correr el Job se ejecuta `sql/06_validaciones.sql` en PostgreSQL (`psql -d dw_cobranza -f sql/06_validaciones.sql`). Devuelve 16 comprobaciones y todas dan **OK**:

| Comprobación | Esperado |
|---|---|
| Honorarios / pagos / gestiones cargados | 160 / 213 / 688 |
| Llamadas / correos / observaciones en `hecho_gestion` | 475 / 53 / 160 |
| Aging: más de 60 / 31-60 / 1-30 / al día / pagado | 92 / 9 / 13 / 8 / 38 |
| Suma de pagos = monto recuperado | 77 547,50 |
| Fechas fuera de `dim_tiempo`, clientes sin dimensión, pagados con saldo ≠ 0, honorarios con saldo sin `dias_atraso` | 0 |

Los valores del aging corresponden a `FECHA_CORTE = 2026-11-21`.

> **Nota:** La profesora verá ejecutar el Job `job_carga_cobranza.kjb` en Spoon en vivo (todos los pasos en verde). La transformación `02_stg_cliente` muestra el paso de anonimización (hash SHA-256 + seudónimo). El script `sql/06_validaciones.sql` devuelve 16/16 OK.

---

## 4. Implementación en PostgreSQL

| Script | Contenido |
|---|---|
| `01_esquemas.sql` | Base `dw_cobranza` y esquemas `stg`, `dw` |
| `02_ddl_stg.sql` | Tablas de staging |
| `03_ddl_dw.sql` | Dimensiones y hechos con PK, FK e índices |
| `04_dim_tiempo.sql` | Carga de `dim_tiempo` con `generate_series` (396 filas) |
| `05_dims_estaticas.sql` | Dimensiones de referencia (estado, método, aging, tipo de actividad, resultado) |
| `06_validaciones.sql` | 16 comprobaciones posteriores a la carga |
| `10_consultas_negocio.sql` | Consultas P1 a P4 |
| `11_conversion_llamadas.sql` | Vista y consulta de resultado de llamada frente a pago |
| `12_olap.sql` | Operaciones OLAP: drill-down, roll-up, slice/dice, cube y pivot |

**Reproducir de cero:**
```bash
# 1. Restaurar origen/u898049063_abmlaw_db.sql en MariaDB (base abmlaw_db) y configurar kettle.properties
psql -U postgres -h localhost -f sql/01_esquemas.sql
for f in 02_ddl_stg 03_ddl_dw 04_dim_tiempo 05_dims_estaticas; do psql -U postgres -h localhost -d dw_cobranza -f sql/$f.sql; done
# 2. Ejecutar el Job (Spoon, o por línea de comandos)
kitchen.bat /file:etl/job_carga_cobranza.kjb /level:Basic
# 3. Validar y consultar
psql -U postgres -h localhost -d dw_cobranza -f sql/06_validaciones.sql
psql -U postgres -h localhost -d dw_cobranza -f sql/10_consultas_negocio.sql
psql -U postgres -h localhost -d dw_cobranza -f sql/11_conversion_llamadas.sql
psql -U postgres -h localhost -d dw_cobranza -f sql/12_olap.sql
```

---

## 5. Resultados: consultas, dashboard y análisis OLAP

### 5.1 Resultados de las consultas (a la fecha de corte 21/11/2026)

**P1: concentración de deuda por empresa** (monto inicial total 169 150,00; saldo pendiente total 91 602,50)

| Empresa | Honorarios | Monto inicial | Saldo pendiente | % del saldo |
|---|---|---|---|---|
| EMPRESA DEMO 4 | 64 | 67 925,00 | 35 645,00 | 38,91 % |
| EMPRESA DEMO 3 | 44 | 49 175,00 | 23 775,00 | 25,95 % |
| EMPRESA DEMO 2 | 26 | 27 200,00 | 16 361,25 | 17,86 % |
| EMPRESA DEMO 1 | 26 | 24 850,00 | 15 821,25 | 17,27 % |

**P2: aging de la cartera**

| Rango | Honorarios | Saldo | % del saldo |
|---|---|---|---|
| Pagado (sin saldo) | 38 | 0,00 | 0,00 % |
| Al día | 8 | 5 991,25 | 6,54 % |
| 1-30 días | 13 | 9 417,50 | 10,28 % |
| 31-60 días | 9 | 5 687,50 | 6,21 % |
| **Más de 60 días** | **92** | **70 506,25** | **76,97 %** |

**P3: recaudo por método de pago** (total 77 547,50)

| Método | Pagos | Recaudo | % |
|---|---|---|---|
| Cheque | 86 | 30 476,25 | 39,3 % |
| Efectivo | 65 | 24 036,25 | 31,0 % |
| Transferencia | 62 | 23 035,00 | 29,7 % |

**P3 y P4: recaudo y gestiones por mes** (noviembre llega solo hasta el 21)

| Mes | Recaudo | Llamadas | Observaciones | Correos | Gestiones totales |
|---|---|---|---|---|---|
| 2025-12 | 1 693,75 | 6 | 1 | 3 | 10 |
| 2026-01 | 6 118,75 | 18 | 10 | 3 | 31 |
| 2026-02 | 5 166,25 | 14 | 8 | 3 | 25 |
| 2026-03 | 6 941,25 | 22 | 10 | 6 | 38 |
| 2026-04 | 7 588,75 | 23 | 13 | 5 | 41 |
| 2026-05 | 6 893,75 | 34 | 19 | 5 | 58 |
| 2026-06 | 7 728,75 | 55 | 21 | 9 | 85 |
| 2026-07 | 11 322,50 | 50 | 14 | 4 | 68 |
| 2026-08 | 4 710,00 | 46 | 15 | 2 | 63 |
| 2026-09 | 8 935,00 | 62 | 15 | 7 | 84 |
| 2026-10 | 7 061,25 | 88 | 15 | 4 | 107 |
| 2026-11 | 3 387,50 | 57 | 19 | 2 | 78 |

La consulta P4 por cliente y mes produce 429 combinaciones con sus gestiones y su recaudo.

**P4 (complemento): resultado de la llamada y pago en el mismo mes** (`sql/11_conversion_llamadas.sql`)

| Resultado de la llamada | Llamadas | Con pago ese mes |
|---|---|---|
| Solicita informacion | 39 | 89,7 % |
| Contactado | 131 | 58,0 % |
| Promesa de pago | 122 | 56,6 % |
| No contesta | 94 | 29,8 % |
| Solicita nueva llamada | 89 | 28,1 % |

Es una asociación: el pago pudo ocurrir antes de la llamada dentro del mismo mes.

### 5.2 Dashboard en Power BI
Proyecto **PBIP** en `powerbi/` (abrir `ProyectoIB.pbip` con Power BI Desktop y pulsar **Actualizar** para cargar los datos de `dw_cobranza`, modo Importar):
- `ProyectoIB.SemanticModel/`: modelo semántico (TMDL) con 12 tablas, 15 relaciones (una inactiva, `sk_tiempo_vencimiento`) y 18 medidas DAX; `dim_tiempo` es la tabla de fechas.
- `ProyectoIB.Report/`: reporte (PBIR) de 3 páginas, 1280 × 720.

**Página 1: Resumen ejecutivo** (honorarios). Cinco tarjetas (saldo pendiente, % del saldo con más de 60 días, % recuperado, honorarios con saldo, % pagados), segmentadores de empresa, estado, rango de aging y cliente, y dos gráficos: deuda por empresa (barras agrupadas: monto inicial, saldo pendiente, recuperado) y saldo en mora por antigüedad.

**Página 2: Recaudo y gestión.** Tarjetas de recaudo, gestiones, recaudo por gestión y llamadas; segmentadores de mes, empresa y cliente; recaudo mensual por método de pago (columnas apiladas), gestiones frente a recaudo por mes (columnas y línea) y el porcentaje de llamadas con pago en el mismo mes por resultado.

**Página 3: OLAP.** Matriz empresa × rango de aging con drill-down a cliente, subtotales y formato de color (más rojo = más saldo en mora), con los mismos segmentadores de la página 1.

**Cómo leerlo (limitaciones del modelo en constelación):** los filtros solo actúan sobre los hechos relacionados con la dimensión filtrada, por eso cada página tiene sus propios segmentadores. El gráfico de resultado de llamada viene de una vista agregada y no responde a los filtros.

**Tarjetas de control** (valores que deben verse tras actualizar):
| Indicador | Valor |
|---|---|
| Honorarios | 160 |
| Saldo pendiente | 91 602,50 |
| Total recuperado | 77 547,50 |
| Recaudo | 77 547,50 |
| Gestiones totales | 688 |
| % Pagados | 23,75 % |
| % Saldo > 60 días | 76,97 % |
| % Honorarios con saldo > 60 días | 75,41 % |

> **Pendiente:** insertar las capturas de las 3 páginas (`docs/img/dashboard_resumen.png`, `docs/img/dashboard_recaudo_gestion.png`, `docs/img/dashboard_olap.png`) tomadas con los datos ya cargados.

### 5.3 Análisis OLAP
Las operaciones están implementadas y verificadas en `sql/12_olap.sql`; el dashboard las reproduce con la matriz, los segmentadores y las jerarquías.

**a) Drill-down / roll-up temporal** (el script baja también a mes):
| Nivel | Período | Recaudo | Pagos |
|---|---|---:|---:|
| Año (roll-up) | 2025 | 1 693,75 | 4 |
| Año (roll-up) | 2026 | 75 853,75 | 209 |
| Trimestre (drill-down) | 2026-T1 | 18 226,25 | 43 |
| Trimestre | 2026-T2 | 22 211,25 | 65 |
| Trimestre | 2026-T3 | 24 967,50 | 68 |
| Trimestre | 2026-T4 | 10 448,75 | 33 |

**b) Slice/dice + cube (solo 2026, empresa × método):**
| Empresa | Cheque | Efectivo | Transferencia | Total |
|---|---:|---:|---:|---:|
| EMPRESA DEMO 4 | 13 175,00 | 10 072,50 | 8 817,50 | 32 065,00 |
| EMPRESA DEMO 3 | 10 426,25 | 6 843,75 | 6 651,25 | 23 921,25 |
| EMPRESA DEMO 2 | 4 076,25 | 2 410,00 | 4 352,50 | 10 838,75 |
| EMPRESA DEMO 1 | 2 288,75 | 4 176,25 | 2 563,75 | 9 028,75 |
| **Total** | **29 966,25** | **23 502,50** | **22 385,00** | **75 853,75** |

**c) Pivot empresa × rango de aging** (honorarios con saldo):
| Empresa | Al día | 1-30 | 31-60 | Más de 60 | Saldo total |
|---|---:|---:|---:|---:|---:|
| EMPRESA DEMO 4 | 2 | 3 | 3 | 38 | 35 645,00 |
| EMPRESA DEMO 3 | 2 | 5 | 3 | 25 | 23 775,00 |
| EMPRESA DEMO 2 | 1 | 3 | 1 | 14 | 16 361,25 |
| EMPRESA DEMO 1 | 3 | 2 | 2 | 15 | 15 821,25 |
| **Total** | **8** | **13** | **9** | **92** | **91 602,50** |

El script devuelve además el saldo de cada rango; el 76,97 % del saldo está en "Más de 60 días".

**d) Drill-down empresa → cliente** (EMPRESA DEMO 4, cartera > 60 días, top 5 por saldo):
| Cliente | Honorarios | Saldo | Días de atraso (máx.) |
|---|---:|---:|---:|
| Cliente 0048 | 2 | 3 118,75 | 162 |
| Cliente 0050 | 2 | 2 700,00 | 220 |
| Cliente 0078 | 2 | 2 200,00 | 244 |
| Cliente 0043 | 2 | 2 075,00 | 305 |
| Cliente 0072 | 2 | 2 006,25 | 294 |

**e) Roll-up con subtotales:** EMPRESA DEMO 4 acumula 38 honorarios y 31 493,75 de saldo en más de 60 días; el total general es 92 honorarios y 70 506,25.

La matriz OLAP en el dashboard (visual 6) permite hacer drill-down desde Empresa hasta Cliente y roll-up con subtotales, replicando esta operación.

---

## 6. Insights y recomendaciones

### 6.1 Insights (verificados contra los datos)
1. **La mora es muy antigua.** 92 de los 122 honorarios con saldo (75 %) tienen más de 60 días de atraso, y concentran el 77 % del saldo pendiente (70 506,25 de 91 602,50).
2. **La recuperación es parcial.** Se ha recuperado el 45,8 % del monto inicial (77 547,50 de 169 150,00) y solo 38 de 160 honorarios (23,75 %) están pagados por completo.
3. **Una empresa pesa más.** EMPRESA DEMO 4 concentra el 38,9 % del saldo pendiente; las otras tres se reparten el resto.
4. **Más gestión se asocia con más recaudo, pero con excepciones.** La correlación entre gestiones y recaudo por mes es positiva y moderada (r ≈ 0,45; r ≈ 0,59 sin noviembre, que está incompleto; solo 12 meses, por lo que es exploratorio). Julio recaudó más (11 322,50) con 68 gestiones, y octubre tuvo la mayor gestión (107) con un recaudo de 7 061,25.
5. **El resultado de la llamada importa.** Tras "No contesta" o "Solicita nueva llamada" solo cerca del 30 % de los clientes paga ese mes, frente a cerca del 57 % tras "Contactado" o "Promesa de pago". "Promesa de pago" no rinde más que "Contactado": el 43 % de las promesas no se traduce en un pago ese mes.
6. **Los métodos de pago están equilibrados** (39 %, 31 % y 30 %): ningún canal domina.

### 6.2 Recomendaciones
1. **Priorizar la cartera de más de 60 días**, que concentra tres cuartas partes de los honorarios con saldo y el 77 % del saldo.
2. **Reforzar el seguimiento de las promesas de pago** (recordatorio posterior a la promesa), porque más de 4 de cada 10 no se cumplen en el mismo mes.
3. **Atender de inmediato a quien solicita información o es contactado**, que son los resultados con mayor tasa de pago.
4. **Cambiar la estrategia con quienes no contestan** (otro canal o horario), porque esos casos casi no derivan en pago.
5. **Medir el recaudo por gestión** como indicador de eficiencia. En el período fue de unos 112,7 por gestión (77 547,50 entre 688 gestiones).

### 6.3 Limitaciones
- Los datos son sintéticos: los hallazgos describen datos simulados.
- Solo hay 4 empresas, por lo que la pregunta 1 se enriquece con el drill-down a cliente.
- Las actividades son muy desiguales (475 llamadas, 160 observaciones, 53 correos) y noviembre está incompleto.
- La relación entre gestión y pago es asociación, no causalidad.

---

## 7. Estructura del repositorio
```
/README.md      informe final
/docs/img/      capturas
/sql/           scripts 01 a 06, 10, 11 y 12
/etl/           job_carga_cobranza.kjb y los 13 .ktr (en la misma carpeta)
/powerbi/       proyecto de Power BI (.pbip, modelo semántico y reporte)
/origen/        u898049063_abmlaw_db.sql
```
No suban `kettle.properties` ni contraseñas.
