# Script de limpieza en Power Query

```powerquery
let
    // Cargo las siete filas que ingresé en Power BI para conservar los datos de origen.
    Origen = Table.FromRows(
        Json.Document(
            Binary.Decompress(
                Binary.FromText("XZBBasMwEEWvMmgdB0m2WndpJ4GWNBAaly5MFoqihcCWjGxBr5Mz9Ai+WEcOhai7mQeP/2faljCyIvAuh8kNcPQOmAAkG9cPYZLKzD8WV8YpXVOKE6e8yCjLqCDnVUs4ooMLo4Y3K7v51l+8UQ6hVEqPzhs3Rqn8J5eLnMfoRqtOXh0ctJpv9i4fPz53dYXDi0hFxhexWFKtmZyHYh/7qrRvIZK6PKP5IoqYWAXsGDrp9Qh1g6QKV+PuV6YWo4v1hOh02sLue9Le4ouaGh5bsjzx8r/nPCP60hcle3jdxpzHn5QideJp518=", BinaryEncoding.Base64),
                Compression.Deflate
            )
        ),
        let _t = ((type nullable text) meta [Serialized.Text = true])
        in type table [id_venta = _t, nombre_producto = _t, categoria = _t, precio = _t, fecha_venta = _t]
    ),

    // Quito los espacios de los extremos para que el nombre del producto quede limpio.
    LimpiarEspacios = Table.TransformColumns(
        Origen,
        {{"nombre_producto", Text.Trim, type text}}
    ),

    // Unifico las mayúsculas de las categorías para agrupar y filtrar con el mismo nombre.
    EstandarizarCategoria = Table.TransformColumns(
        LimpiarEspacios,
        {{"categoria", Text.Proper, type text}}
    ),

    // Excluyo los registros de prueba porque no representan ventas para el análisis.
    EliminarPruebas = Table.SelectRows(
        EstandarizarCategoria,
        each [categoria] <> "Prueba"
    ),

    // Defino los tipos y uso en-US para interpretar correctamente el punto decimal.
    TiparColumnas = Table.TransformColumnTypes(
        EliminarPruebas,
        {
            {"id_venta", Int64.Type},
            {"nombre_producto", type text},
            {"categoria", type text},
            {"precio", type number},
            {"fecha_venta", type date}
        },
        "en-US"
    )
in
    TiparColumnas
```
