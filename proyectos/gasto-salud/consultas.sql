-- Proyecto 2: Gasto en salud por destino
-- Consultas que alimentan el tablero. Modelo en datos/modelo.sql.
-- Probadas en SQLite; corren en PostgreSQL con cambios mínimos.

-- name: gasto_por_anio
-- Base del tablero: gasto en salud por habitante, por país y año (2000 a 2015).
SELECT
    d.pais_es,
    d.region,
    g.anio,
    ROUND(g.gasto_salud_pc, 0) AS gasto_salud_pc
FROM gasto_salud AS g
JOIN dim_pais AS d ON d.pais = g.pais
WHERE g.anio BETWEEN 2000 AND 2015
ORDER BY g.anio, g.gasto_salud_pc DESC;

-- name: indice_vs_promedio_2015
-- Índice 2015: gasto de cada país dividido por el promedio de los 35 países (promedio = 1,00).
SELECT
    d.pais_es,
    d.region,
    ROUND(g.gasto_salud_pc, 0) AS gasto_salud_pc,
    ROUND(g.gasto_salud_pc / AVG(g.gasto_salud_pc) OVER (), 2) AS indice_vs_promedio
FROM gasto_salud AS g
JOIN dim_pais AS d ON d.pais = g.pais
WHERE g.anio = 2015
ORDER BY indice_vs_promedio DESC;

-- name: promedio_por_region_2015
-- Promedio, mínimo y máximo por región en 2015.
SELECT
    d.region,
    COUNT(*)                       AS paises,
    ROUND(AVG(g.gasto_salud_pc), 0) AS gasto_promedio,
    ROUND(MIN(g.gasto_salud_pc), 0) AS gasto_minimo,
    ROUND(MAX(g.gasto_salud_pc), 0) AS gasto_maximo
FROM gasto_salud AS g
JOIN dim_pais AS d ON d.pais = g.pais
WHERE g.anio = 2015
GROUP BY d.region
ORDER BY gasto_promedio DESC;

-- name: crecimiento_2005_2015
-- Crecimiento real del gasto por habitante entre 2005 y 2015 (agregación condicional).
WITH base AS (
    SELECT
        pais,
        MAX(CASE WHEN anio = 2005 THEN gasto_salud_pc END) AS g2005,
        MAX(CASE WHEN anio = 2015 THEN gasto_salud_pc END) AS g2015
    FROM gasto_salud
    GROUP BY pais
)
SELECT
    d.pais_es,
    ROUND(b.g2005, 0) AS gasto_2005,
    ROUND(b.g2015, 0) AS gasto_2015,
    ROUND(100.0 * (b.g2015 / b.g2005 - 1), 1) AS crecimiento_pct
FROM base AS b
JOIN dim_pais AS d ON d.pais = b.pais
WHERE b.g2005 IS NOT NULL AND b.g2015 IS NOT NULL
ORDER BY crecimiento_pct DESC;

-- name: destinos_seleccionados_2015
-- Comparación de destinos seleccionados para el ejemplo, contra Chile como referencia regional.
WITH chile AS (
    SELECT gasto_salud_pc AS g_chile
    FROM gasto_salud
    WHERE pais = 'Chile' AND anio = 2015
)
SELECT
    d.pais_es,
    ROUND(g.gasto_salud_pc, 0) AS gasto_salud_pc,
    ROUND(g.gasto_salud_pc / c.g_chile, 1) AS veces_chile
FROM gasto_salud AS g
JOIN dim_pais AS d ON d.pais = g.pais
CROSS JOIN chile AS c
WHERE g.anio = 2015
  AND g.pais IN ('United States', 'Spain', 'Italy', 'France', 'United Kingdom', 'Mexico', 'Chile', 'Japan')
ORDER BY gasto_salud_pc DESC;
