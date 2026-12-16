# Portfolio de BI · Andrea Meaño

Analista de BI en Buenos Aires. Ingeniera, con formación en sistemas y experiencia creando dashboards de Business Intelligence en energía, tecnología, finanzas y salud. Trabajo como nexo entre negocio y equipos técnicos: relevo necesidades, defino métricas, modelo los datos y construyo el tablero.

**Ver el portfolio:** https://anmrucv-pbi.github.io/portafolio/

## Proyectos

| Proyecto | Qué muestra | Herramientas |
|---|---|---|
| [¿Cómo creció un e-commerce en 2024?](proyectos/tpi-bi-consulting/) | Trabajo final de Business Intelligence Consulting (Talento Tech): limpieza e integración de cinco tablas, dashboard y storytelling con recomendaciones. Datos ficticios del curso. | Excel, Google Sheets, Looker Studio |
| [Ventas y campañas de marketing](proyectos/tpi-data-analytics/) | Trabajo final de Data Analytics (Talento Tech): qué impulsa el ingreso y qué canal de campaña funciona mejor. Datos ficticios del curso. | Python: pandas, NumPy, SciPy, Matplotlib, Seaborn, Plotly |
| [Gestión de inventario](https://github.com/anmrucv-pbi/Proyecto-final-pyt) | Programa de consola para registrar, buscar, actualizar y eliminar productos, con reporte de bajo stock. | Python, SQLite |
| [Dashboard de ventas y desempeño](proyectos/dashboard-ventas/) | Facturación por mercado, medio de envío, vendedor y categoría, en cuatro páginas con navegación y filtros. Dataset público Northwind. | Power BI |
| [Tarifas de proveedores de desarrollo](proyectos/tarifas-proveedores/) | Prueba técnica con datos ficticios: qué proveedor conviene para cada perfil y modalidad, y una oportunidad de ahorro de hasta 34,6 % en el perfil más contratado. | Power BI, SQL |
| [Turismo emisivo en América Latina](proyectos/turismo-emisivo/) | Proyecto de muestra con datos públicos del Banco Mundial, la OMT y Airbus: cuántos viajan al exterior y cómo cambia la demanda. | SQL, tablero web |
| [Gasto en salud por destino](proyectos/gasto-salud/) | Proyecto de muestra con datos públicos de la OCDE: gasto en salud por habitante como referencia de costo médico por país. | SQL, tablero web |

Cada tablero web incluye las preguntas de negocio, la definición de las métricas, los hallazgos y el archivo `consultas.sql` con las consultas que generan cada cifra.

Los tableros que desarrollé en las empresas donde trabajé son privados y confidenciales. Por eso en el portfolio los describo en palabras y no los muestro.

## Apps

Apps de práctica hechas con desarrollo asistido por IA. Son públicas y no usan datos reales.

| App | Qué hace | Tecnología |
|---|---|---|
| [CRM de clientes](https://github.com/Zentenio/crm-clientes-practica) | Seguimiento comercial de clientes con tablero kanban por etapas, alertas y resumen. Demo: http://64.177.48.210/ | Next.js, React, TypeScript, Tailwind CSS |
| [Libreta de Fierros](https://github.com/anmrucv-pbi/progreso-entrenamiento-practica) | Registra entrenamientos de fuerza y muestra la progresión por ejercicio. Demo: https://anmrucv-pbi.github.io/progreso-entrenamiento-practica/libreta-de-fierros.html | Next.js, React, TypeScript, Tailwind CSS |
| [Atlas de Sellos](https://github.com/anmrucv-pbi/atlas-de-sellos-practica) | Tracker de viajes con mapa del mundo interactivo, estadísticas y gráficos. Demo: https://anmrucv-pbi.github.io/atlas-de-sellos-practica/ | Next.js, React, TypeScript, d3-geo, Tailwind CSS |

## Estructura

```
index.html                 Portada: perfil, proyectos, experiencia, habilidades y contacto
assets/                    Estilos y gráficos compartidos (JavaScript sin librerías)
datos/                     Datos públicos en CSV, modelo de datos (modelo.sql) y fuentes
proyectos/<proyecto>/      Tablero (index.html), consultas.sql y resultados (datos.js)
```

## Contacto

- Correo: anmrucv@gmail.com
- LinkedIn: [linkedin.com/in/andrea-meaño-b4991a52](https://www.linkedin.com/in/andrea-mea%C3%B1o-b4991a52/)
