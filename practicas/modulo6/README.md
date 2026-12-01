# Preparación de datos de ventas en Power BI

También está disponible la [Práctica 2 de la Unidad 8 sobre limpieza de datos con lenguaje M](../../lenguaje-m-editor-avanzado/README.md).

Para esta práctica trabajé con `Ventas_export_legacy.xlsx`. La idea era dejar los datos listos para el análisis. Usé Power Query para limpiar el archivo y separar las ventas de los datos de los clientes.

## 1. Carga y tipos de datos

Importé el archivo con el conector de Excel y revisé la vista previa. Una vez en Power Query, usé la primera fila como encabezados y cambié los nombres técnicos por nombres en español, como `id_operacion`, `id_cliente` y `fecha_venta`.

Dejé `fecha_venta` como **Fecha** para poder filtrar por día, mes o año. Usé la configuración regional para interpretar bien las fechas y los separadores decimales del archivo. Los códigos de operación y de cliente quedaron como **Texto** porque tienen letras y números. El código de producto y la cantidad quedaron como **Entero**. Los teléfonos quedaron como **Texto** porque son datos de contacto y pueden incluir guiones.

## 2. Limpieza de duplicados y nulos

Primero quité los duplicados por `id_operacion`, porque cada operación tiene que aparecer una sola vez. Un mismo cliente puede hacer varias compras, así que conservé las operaciones con el mismo `id_cliente`. Después eliminé una fila que estaba completamente vacía.

Para los correos y teléfonos vacíos usé `S/CORREO` y `S/TEL`. Así quedó indicado que faltaba el dato de contacto y pude conservar el registro.

Para los importes usé los datos de cada operación:

- Si faltaba el **descuento**, lo calculé con `1 − total_venta / (cantidad × precio_unitario)` cuando tenía los importes necesarios y el subtotal era distinto de cero. Cada venta podía tener su propio descuento, incluso dentro del mismo rubro.
- Si faltaba el **total de venta**, lo calculé con `cantidad × precio_unitario × (1 − descuento)` y lo redondeé a dos decimales. El cálculo se aplicó solo a los totales vacíos cuando tenía los tres datos.
- Excluí una operación que tenía 5 unidades a 8 y venía sin descuento ni total. Con esos datos pude calcular un subtotal de 40, pero me faltaba información para saber cuánto se cobró.

Al final dejé `precio_unitario` y `descuento` como **Número decimal**, para admitir precios con centavos y descuentos como `0,05`. Usé **Número decimal fijo** para `total_venta` porque es un importe monetario.

## 3. Separación de clientes y ventas

Dupliqué la consulta limpia y usé **Quitar otras columnas** para quedarme con los campos que correspondían a cada tabla.

| Tabla | Qué contiene | Resultado |
| --- | --- | --- |
| `D_Clientes` | Los datos del cliente, como nombre, correo, teléfono y ubicación. Quité duplicados por `id_cliente`. | 119 clientes |
| `F_Ventas` | El código de operación, el cliente, la fecha, el producto, la cantidad, el precio unitario, el descuento y el total. | 899 operaciones |

Conservé `id_cliente` en ambas tablas para poder identificar a qué cliente corresponde cada venta. Dejé `Base_Ventas` en Power Query con la carga deshabilitada. Al cerrar y aplicar, comprobé que las dos tablas finales aparecieran en Power BI Desktop.

## Capturas

**Ventas.** Pasos aplicados y perfil de las columnas numéricas.

![Pasos aplicados y perfil de F_Ventas](capturas/pasos-ventas.jpg)

**Clientes.** Pasos aplicados hasta dejar una fila por cliente. Recorté la captura para que no se vean nombres, correos ni teléfonos.

![Pasos aplicados de D_Clientes](capturas/pasos-clientes.png)

**Carga en Power BI Desktop.** Las dos tablas finales aparecen en el panel Datos.

![D_Clientes y F_Ventas cargadas en Power BI Desktop](capturas/modelo-cargado.jpg)

## Archivo de Power BI

[Descargar el archivo de la práctica](Modulo6_PB%26TD.pbix)
