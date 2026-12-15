-- Proyecto 1: Turismo emisivo en América Latina
-- Consultas que alimentan el tablero. Modelo en datos/modelo.sql.
-- Probadas en SQLite; corren en PostgreSQL con cambios mínimos.

-- name: kpi_argentina
-- KPIs de cabecera: salidas por cada 1.000 habitantes en 2017,
-- variación contra 2016 y contra 10 años antes (2007).
WITH ar AS (
    SELECT
        MAX(CASE WHEN anio = 2017 THEN salidas_x1000 END) AS s2017,
        MAX(CASE WHEN anio = 2016 THEN salidas_x1000 END) AS s2016,
        MAX(CASE WHEN anio = 2007 THEN salidas_x1000 END) AS s2007
    FROM salidas_turisticas
    WHERE pais = 'Argentina'
)
SELECT
    ROUND(s2017, 1)                          AS salidas_2017,
    ROUND(100.0 * (s2017 / s2016 - 1), 1)    AS var_vs_2016_pct,
    ROUND(s2017 / s2007, 2)                  AS veces_vs_2007
FROM ar;

-- name: variacion_argentina
-- Serie de Argentina con variación interanual (función de ventana LAG).
SELECT
    anio,
    ROUND(salidas_x1000, 1) AS salidas_x1000,
    ROUND(100.0 * (salidas_x1000 / LAG(salidas_x1000) OVER (ORDER BY anio) - 1), 1) AS var_interanual_pct
FROM salidas_turisticas
WHERE pais = 'Argentina'
ORDER BY anio;

-- name: serie_latam
-- Serie de todos los países de América Latina (JOIN con la dimensión de países).
SELECT
    d.pais_es,
    s.anio,
    ROUND(s.salidas_x1000, 1) AS salidas_x1000
FROM salidas_turisticas AS s
JOIN dim_pais AS d ON d.pais = s.pais
WHERE d.region = 'América Latina'
  AND s.salidas_x1000 IS NOT NULL
ORDER BY d.pais_es, s.anio;

-- name: ranking_latam_2017
-- Ranking 2017: qué tan viajera es cada población de la región.
SELECT
    RANK() OVER (ORDER BY s.salidas_x1000 DESC) AS puesto,
    d.pais_es,
    ROUND(s.salidas_x1000, 1) AS salidas_x1000
FROM salidas_turisticas AS s
JOIN dim_pais AS d ON d.pais = s.pais
WHERE d.region = 'América Latina'
  AND s.anio = 2017
ORDER BY puesto;

-- name: llegadas_por_region
-- Llegadas de turistas internacionales por región de destino y participación en el total del año.
SELECT
    CASE region
        WHEN 'Europe'         THEN 'Europa'
        WHEN 'Asia & Pacific' THEN 'Asia y Pacífico'
        WHEN 'Americas'       THEN 'Américas'
        WHEN 'Middle East'    THEN 'Medio Oriente'
        WHEN 'Africa'         THEN 'África'
        ELSE region
    END AS region,
    anio,
    llegadas,
    ROUND(100.0 * llegadas / SUM(llegadas) OVER (PARTITION BY anio), 1) AS participacion_pct
FROM llegadas_region
WHERE anio >= 2010
ORDER BY anio, llegadas DESC;

-- name: viajes_aereos_2019
-- Viajes en avión por habitante en 2019 (complementa la serie de salidas, que llega a 2017).
SELECT
    d.pais_es,
    v.viajes_aereos_per_capita
FROM viajes_aereos AS v
JOIN dim_pais AS d ON d.pais = v.pais
WHERE d.region = 'América Latina'
  AND v.anio = 2019
ORDER BY v.viajes_aereos_per_capita DESC;
