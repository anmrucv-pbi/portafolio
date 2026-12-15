# Fuentes de los datos públicos

Los CSV de esta carpeta son copias de datos públicos, con las columnas renombradas al español. No se modificaron los valores.

| Archivo | Contenido | Fuente original | Versión usada |
|---|---|---|---|
| `salidas_turisticas.csv` | Salidas turísticas al exterior por cada 1.000 habitantes, por país y año (1995 a 2017) | Banco Mundial, World Development Indicators (ST.INT.DPRT y SP.POP.TOTL) | Our World in Data, "Number of tourist departures per 1000 - World Bank & UN (2019)" |
| `llegadas_region.csv` | Llegadas de turistas internacionales por región de destino (1950 a 2018) | OMT (UNWTO), World Tourism Barometer | Our World in Data, "Tourism data by World Region - UNWTO (2019)" |
| `viajes_aereos.csv` | Viajes en avión por habitante, por país (2018 y 2019) | Airbus, Global Market Forecast | Our World in Data, "Air travel trips per capita (Airbus, 2019)" |
| `gasto_salud.csv` | Gasto en salud por habitante, dólares internacionales de 2010 (1970 a 2015) | OCDE, Health Expenditure and Financing (OECD.Stat) | Our World in Data, "Health Expenditure and Financing - OECDstat (2017)" |

Repositorio de Our World in Data: https://github.com/owid/owid-datasets

`modelo.sql` crea las tablas y la dimensión de países (`dim_pais`) que usan las consultas de cada proyecto.
