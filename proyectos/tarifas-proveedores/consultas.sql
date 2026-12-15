-- Proyecto: Análisis tarifario de proveedores de células de desarrollo
-- Prueba técnica con datos ficticios. Tabla de trabajo: tarifas.csv
--
-- CREATE TABLE tarifas (
--     perfil       TEXT,     -- perfil técnico y seniority
--     proveedor    TEXT,     -- Proveedor A a E
--     modalidad    TEXT,     -- 'Célula' o 'Tiempo y material'
--     tarifa_hora  INTEGER   -- tarifa por hora
-- );

-- name: mas_barato_por_perfil
-- Opción más barata (proveedor + modalidad) para cada perfil, con ROW_NUMBER.
WITH ranking AS (
    SELECT
        perfil, proveedor, modalidad, tarifa_hora,
        ROW_NUMBER() OVER (PARTITION BY perfil ORDER BY tarifa_hora, proveedor, modalidad) AS orden
    FROM tarifas
)
SELECT perfil, proveedor, modalidad, tarifa_hora
FROM ranking
WHERE orden = 1
ORDER BY perfil;

-- name: perfiles_ganados
-- En cuántos perfiles cada proveedor tiene la tarifa más baja (cuenta los empates).
WITH minimo AS (
    SELECT perfil, MIN(tarifa_hora) AS tarifa_min
    FROM tarifas
    GROUP BY perfil
)
SELECT
    t.proveedor,
    COUNT(DISTINCT t.perfil) AS perfiles_con_tarifa_minima
FROM tarifas AS t
JOIN minimo AS m ON m.perfil = t.perfil AND m.tarifa_min = t.tarifa_hora
GROUP BY t.proveedor
ORDER BY perfiles_con_tarifa_minima DESC;

-- name: promedio_por_proveedor
-- Tarifa promedio por proveedor y modalidad, y diferencia de la célula contra tiempo y material.
SELECT
    proveedor,
    ROUND(AVG(CASE WHEN modalidad = 'Célula' THEN tarifa_hora END), 0)            AS promedio_celula,
    ROUND(AVG(CASE WHEN modalidad = 'Tiempo y material' THEN tarifa_hora END), 0) AS promedio_tym,
    ROUND(100.0 * (AVG(CASE WHEN modalidad = 'Célula' THEN tarifa_hora END)
                 / AVG(CASE WHEN modalidad = 'Tiempo y material' THEN tarifa_hora END) - 1), 1) AS celula_vs_tym_pct
FROM tarifas
GROUP BY proveedor
ORDER BY promedio_celula;

-- name: tarifas_por_perfil
-- Base del tablero: todas las tarifas, para filtrar por perfil y modalidad.
SELECT perfil, proveedor, modalidad, tarifa_hora
FROM tarifas
ORDER BY perfil, tarifa_hora;

-- name: escenario_analista_funcional_sr
-- Escenario: el perfil más contratado (Analista Funcional Sr.) hoy se contrata por tiempo y material
-- con los proveedores E y A. ¿Cuánto cambia la tarifa si pasa a la opción más barata?
WITH af AS (
    SELECT proveedor, modalidad, tarifa_hora
    FROM tarifas
    WHERE perfil = 'Analista Funcional Sr.'
),
mejor AS (
    SELECT MIN(tarifa_hora) AS tarifa_min FROM af
)
SELECT
    a.proveedor,
    a.modalidad,
    a.tarifa_hora,
    ROUND(100.0 * (m.tarifa_min * 1.0 / a.tarifa_hora - 1), 1) AS ahorro_vs_mejor_opcion_pct
FROM af AS a
CROSS JOIN mejor AS m
ORDER BY a.tarifa_hora;
