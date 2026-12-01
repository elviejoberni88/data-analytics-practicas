# Data Analytics — Prácticas

Repositorio con los scripts y entregables del curso Data Scientist (Coderhouse), con prácticas de **Microsoft SQL Server 2025** y **Power BI**.

**Módulo 6 · Unidad 8.** [Práctica 2: escribir tu propio script de limpieza en M](lenguaje-m-editor-avanzado/README.md). Incluye el [script de `ventas_raw`](lenguaje-m-editor-avanzado/script_limpieza.md) y las cuatro respuestas de la consigna.

## Proyecto RetailPro

Proyecto final del curso: dashboard de inteligencia de negocios sobre una cadena de retail de tecnología. La base `Ventas_Tech_DB` es el back-end que se usa en los módulos 5 a 8.

| Módulo | Script | Descripción |
|---|---|---|
| 3 | [`RetailPro/modulo3/ventas_tech_db.sql`](RetailPro/modulo3/ventas_tech_db.sql) | Esquema normalizado (3NF) de `Ventas_Tech_DB`: categorías, clientes, productos y ventas, con 25 registros iniciales. |
| 4 | [`RetailPro/modulo4/m4_consultas_negocio.sql`](RetailPro/modulo4/m4_consultas_negocio.sql) | Consultas de negocio sobre `Ventas_Tech_DB`: resumen mensual, ranking de productos, clientes recurrentes y comparación con el promedio. |
| 5 | [`RetailPro/modulo5/m5_consultas_joins.sql`](RetailPro/modulo5/m5_consultas_joins.sql) | Consultas con JOINs sobre `Ventas_Tech_DB`: vista base para Power BI, clientes sin ventas, productos sin ventas y consolidado por canal. |

## Prácticas de clase

| Módulo | Entrega | Descripción |
|---|---|---|
| 2 — Unidad 1 | [`practicas/modulo2/modulo2_unidad1_diseno.sql`](practicas/modulo2/modulo2_unidad1_diseno.sql) | Diseño de las tablas `clientes` y `productos` (DDL). |
| 3 | [`practicas/modulo3/ddl_dml_bodega.sql`](practicas/modulo3/ddl_dml_bodega.sql) | DDL y DML del inventario de BodegaTech: tabla `inventario` con 10 productos, ventas y baja lógica. |
| 6 | [Preparación de datos de ventas en Power BI](practicas/modulo6/README.md) | Limpieza de datos en Power Query y separación de ventas y clientes, con capturas y archivo de Power BI. |
| 6, Unidad 8 | [Práctica 2 de lenguaje M](lenguaje-m-editor-avanzado/README.md) | Limpieza manual en el Editor avanzado sobre siete registros de `ventas_raw`. |

## Estructura del repositorio

```
.
├── lenguaje-m-editor-avanzado/
│   ├── README.md
│   └── script_limpieza.md
├── RetailPro/
│   ├── modulo3/
│   │   └── ventas_tech_db.sql
│   ├── modulo4/
│   │   └── m4_consultas_negocio.sql
│   └── modulo5/
│       └── m5_consultas_joins.sql
├── practicas/
│   ├── modulo2/
│   │   └── modulo2_unidad1_diseno.sql
│   ├── modulo3/
│   │   └── ddl_dml_bodega.sql
│   └── modulo6/
│       ├── README.md
│       ├── capturas/
│       └── Modulo6_PB&TD.pbix
└── README.md
```

## Cómo ejecutar

1. Contar con un servidor SQL Server (en este proyecto se usa la imagen oficial en Docker, `mcr.microsoft.com/mssql/server:2025-latest`).
2. Abrir el script en VS Code con la extensión **SQL Server (mssql)** — o en SQL Server Management Studio — y conectarse al servidor.
3. Ejecutar el archivo completo.

## Notas

- Los scripts son **repetibles**: eliminan las tablas con `DROP TABLE IF EXISTS` en orden inverso a las dependencias antes de crearlas.
- `ventas_tech_db.sql` crea la base `Ventas_Tech_DB` solo si no existe (`IF DB_ID(...) IS NULL`) y se posiciona en ella con `USE`.
- Los importes se almacenan con `DECIMAL(10,2)` (nunca `FLOAT`) para evitar errores de redondeo en las agregaciones.
- `ventas_tech_db.sql` incluye `CHECK` constraints que impiden precios y stock negativos y cantidades no positivas (`cantidad > 0`).
