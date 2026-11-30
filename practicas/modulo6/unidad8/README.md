# Unidad 8 · Limpieza de datos con lenguaje M

En esta práctica trabajé con siete registros de venta. Limpié los espacios en los nombres de productos, unifiqué las categorías y filtré los dos registros de prueba. Al final quedaron **cinco ventas** con sus tipos de datos definidos.

El código completo está en [script_limpieza.md](script_limpieza.md).

## ¿Qué cambiaría si usara `Text.Upper`?

Cambiaría el filtro de `[categoria] <> "Prueba"` a `[categoria] <> "PRUEBA"`. Con `Text.Upper`, la categoría queda toda en mayúsculas. Como M distingue mayúsculas y minúsculas al comparar estos textos, el filtro tiene que usar el mismo formato.

## ¿Qué pasaría si llegara una categoría `"prueba "`?

Seguiría apareciendo en la tabla. `Text.Proper` la dejaría como `"Prueba "`, con un espacio al final, y el filtro busca exactamente `"Prueba"`. Para resolverlo, agregaría `Text.Trim` en la columna `categoria` antes de estandarizarla. En el script actual, el recorte se aplica a `nombre_producto`.

## ¿Cuál es la diferencia entre `Text.Trim` y `Text.Clean`?

`Text.Trim` quita espacios al inicio y al final. Por ejemplo, `" Laptop Pro 15 "` queda como `"Laptop Pro 15"` y mantiene los espacios entre palabras. `Text.Clean` elimina caracteres de control, como tabulaciones o saltos de línea, incluso si están en el medio del texto.

## ¿Por qué filtré después de estandarizar?

Primero apliqué `Text.Proper` para que variantes como `"PRUEBA"`, `"prueba"` y `"Prueba"` quedaran con la misma escritura. Así pude sacar los registros de prueba con una sola condición. Si hubiera filtrado antes, alguna variante podría haber pasado el filtro.
