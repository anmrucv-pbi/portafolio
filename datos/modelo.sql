-- Modelo de datos de los proyectos de muestra (SQLite / PostgreSQL)
-- Tablas de hechos: una por fuente pública (ver datos/FUENTES.md).
-- Dimensión: dim_pais, para traducir nombres al español y agrupar por región.

CREATE TABLE salidas_turisticas (
    pais           TEXT    NOT NULL,   -- país de residencia del viajero (nombre en inglés, como en la fuente)
    anio           INTEGER NOT NULL,
    salidas_x1000  REAL,               -- salidas turísticas al exterior por cada 1.000 habitantes
    PRIMARY KEY (pais, anio)
);

CREATE TABLE llegadas_region (
    region    TEXT    NOT NULL,        -- región de destino (OMT/UNWTO)
    anio      INTEGER NOT NULL,
    llegadas  INTEGER,                 -- llegadas de turistas internacionales
    PRIMARY KEY (region, anio)
);

CREATE TABLE viajes_aereos (
    pais                      TEXT    NOT NULL,
    anio                      INTEGER NOT NULL,
    viajes_aereos_per_capita  REAL,    -- viajes en avión por habitante por año
    PRIMARY KEY (pais, anio)
);

CREATE TABLE gasto_salud (
    pais            TEXT    NOT NULL,
    anio            INTEGER NOT NULL,
    gasto_salud_pc  REAL,              -- gasto en salud por habitante, dólares internacionales de 2010
    PRIMARY KEY (pais, anio)
);

CREATE TABLE dim_pais (
    pais     TEXT PRIMARY KEY,         -- clave: nombre en inglés, igual que en las tablas de hechos
    pais_es  TEXT NOT NULL,
    region   TEXT NOT NULL
);

INSERT INTO dim_pais (pais, pais_es, region) VALUES
-- América Latina
('Argentina','Argentina','América Latina'),
('Bolivia','Bolivia','América Latina'),
('Brazil','Brasil','América Latina'),
('Chile','Chile','América Latina'),
('Colombia','Colombia','América Latina'),
('Costa Rica','Costa Rica','América Latina'),
('Ecuador','Ecuador','América Latina'),
('Mexico','México','América Latina'),
('Panama','Panamá','América Latina'),
('Paraguay','Paraguay','América Latina'),
('Peru','Perú','América Latina'),
('Uruguay','Uruguay','América Latina'),
('Venezuela','Venezuela','América Latina'),
-- América del Norte
('United States','Estados Unidos','América del Norte'),
('Canada','Canadá','América del Norte'),
-- Europa
('Austria','Austria','Europa'),
('Belgium','Bélgica','Europa'),
('Czech Republic','República Checa','Europa'),
('Denmark','Dinamarca','Europa'),
('Estonia','Estonia','Europa'),
('Finland','Finlandia','Europa'),
('France','Francia','Europa'),
('Germany','Alemania','Europa'),
('Greece','Grecia','Europa'),
('Hungary','Hungría','Europa'),
('Iceland','Islandia','Europa'),
('Ireland','Irlanda','Europa'),
('Italy','Italia','Europa'),
('Latvia','Letonia','Europa'),
('Luxembourg','Luxemburgo','Europa'),
('Netherlands','Países Bajos','Europa'),
('Norway','Noruega','Europa'),
('Poland','Polonia','Europa'),
('Portugal','Portugal','Europa'),
('Slovak Republic','Eslovaquia','Europa'),
('Slovenia','Eslovenia','Europa'),
('Spain','España','Europa'),
('Sweden','Suecia','Europa'),
('Switzerland','Suiza','Europa'),
('Turkey','Turquía','Europa'),
('United Kingdom','Reino Unido','Europa'),
-- Asia, Oceanía y Medio Oriente
('Australia','Australia','Asia y Oceanía'),
('Israel','Israel','Asia y Oceanía'),
('Japan','Japón','Asia y Oceanía'),
('Korea','Corea del Sur','Asia y Oceanía'),
('New Zealand','Nueva Zelanda','Asia y Oceanía');
