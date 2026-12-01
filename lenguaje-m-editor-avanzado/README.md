# Práctica 2 · Escribir tu propio script de limpieza en M

**Módulo 6 · Unidad 8**

Cargué los siete registros de la consigna en la consulta `ventas_raw` y escribí los pasos de limpieza en el Editor avanzado de Power Query. Usé `Text.Trim` para limpiar los nombres de productos, `Text.Proper` para unificar las categorías y `Table.SelectRows` para excluir los registros de prueba. Al final, con `Table.TransformColumnTypes`, dejé el ID como entero, el precio como número, la fecha como fecha y los nombres y categorías como texto.

El filtro excluye los IDs `3` y `6`. Quedan **cinco ventas**, con los IDs `1`, `2`, `4`, `5` y `7`.

El código completo está en [script_limpieza.md](script_limpieza.md).

## ¿Qué cambiaría si usara `Text.Upper`?

Cambiaría el filtro de `[categoria] <> "Prueba"` a `[categoria] <> "PRUEBA"`. Con `Text.Upper`, la categoría queda toda en mayúsculas. Como M distingue mayúsculas y minúsculas al comparar estos textos, el filtro tiene que usar el mismo formato.

## ¿Qué pasaría si llegara una categoría `"prueba "`?

Seguiría apareciendo en la tabla. `Text.Proper` la dejaría como `"Prueba "`, con un espacio al final, y el filtro busca exactamente `"Prueba"`. Para resolverlo, agregaría `Text.Trim` en la columna `categoria` antes de estandarizarla. En el script actual, el recorte se aplica a `nombre_producto`.

## ¿Cuál es la diferencia entre `Text.Trim` y `Text.Clean`?

`Text.Trim` quita espacios al inicio y al final. Por ejemplo, `" Laptop Pro 15 "` queda como `"Laptop Pro 15"` y mantiene los espacios entre palabras. `Text.Clean` elimina caracteres de control, como tabulaciones o saltos de línea, incluso si están en el medio del texto.

## ¿Por qué filtré después de estandarizar?

Primero apliqué `Text.Proper` para que variantes como `"PRUEBA"`, `"prueba"` y `"Prueba"` quedaran con la misma escritura. Así pude sacar los registros de prueba con una sola condición. Si hubiera filtrado antes, alguna variante podría haber pasado el filtro.
