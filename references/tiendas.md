# Cómo buscar en cada tienda (observado el 2026-12-07/08)

Las webs cambian. Si una ruta falla, usa la caja de búsqueda de la portada y
actualiza esta tabla.

**En las rutas `/busqueda?controller=search`** (Computer Shop, SercoPlus, C&C,
Infotec, Yamoshi) el texto extraído puede traer 1 solo producto aunque haya
muchos. Siempre toma captura, compara la cantidad de resultados en pantalla con
lo leído y baja o pagina. Usa el dominio sin `www.` (con `www.` la redirección
duplicó el término en C&C, Infotec y SercoPlus).

| Tienda | Cómo buscar | Cuidado |
|---|---|---|
| computershopperu.com | `/busqueda?controller=search&s=TERMINO` | `get_page_text` devuelve solo 1 artículo: usar captura. El orden de resultados es malo: probar varios términos. El stock exacto está en la ficha. "Consultar disponibilidad" / Stock 0 = no hay |
| compuvisionperu.pe | `/CYM/shop-list-prod.php?search=TERMINO` | Esperar ~6 s y usar captura. Compuplaza tienda 123 |
| sercoplus.com | `/busqueda?controller=search&s=TERMINO` | Revisar "Stock: 0" bajo cada producto |
| cyccomputer.pe | `/busqueda?controller=search&s=TERMINO` | |
| infotec.com.pe | `/busqueda?controller=search&s=TERMINO` | El texto puede mostrar solo 1 resultado: usar captura |
| yamoshi.com.pe | `/busqueda?controller=search&s=TERMINO` | `?s=` no filtra |
| memorykings.pe | `/resultados/TERMINO` | Un término con espacios dio error 403: usar una palabra. Los resultados quedan debajo del banner: bajar y leer "Mostrando N productos" (el texto extraído trae solo 1) |
| impacto.com.pe | Caja de búsqueda de la portada | `/catalogo?keyword=` da 404 o página vacía |
| cybercatsac.com | `/buscar/TERMINO` | |
| misigaming.com | `/search?search_text=TERMINO` | |
| cppstore.pe | `/?search=TERMINO` | `?s=` muestra la portada |
| datastoregaming.com | Caja de búsqueda de la portada | Marca "Agotado" en la tarjeta |
| cgs-computer.pe | Caja de búsqueda de la portada | Sale un aviso de boletín: cerrarlo, no suscribirse. A veces la búsqueda no se ejecuta y queda la portada: reintentar |
| paradagamer.com | `/products?query=TERMINO` | |
| pcbyte.com.pe | `/?s=TERMINO&post_type=product` | |
| keagamerstore.com | `/?s=TERMINO&post_type=product` | CyberPlaza |
| emsolutions.com.pe | `/?s=TERMINO&post_type=product` | |
| pcspeed.com.pe | `/?s=TERMINO&post_type=product` | Algunos CPU solo con PC completa |
| miaugaming.com | `/?s=TERMINO&post_type=product` | |
| compugo.pe | `/?s=TERMINO&post_type=product` | |
| mmstoreperu.com | `/es-pe/search?q=TERMINO` | Sobre todo periféricos |
| compuvisionhermanos.com | Periféricos y discos | No tiene categoría de placas |
| amazonconluis.com | Subastas y PCs armadas | No se halló buscador de piezas |

Otras vistas fuera de los marcadores: Technology (technology.com.pe), Pegasus,
Computer House, Mesajil, Mercado Libre Perú (marketplace: revisar vendedor y
sobreprecio; no es "tienda formal de Wilson").

No venden piezas: Profesional Review y Geeknetic (noticias).

## Notas 2026-12-08 (SSD)
- PrestaShop (Computer Shop, C&C): leer resultados con javascript_tool sobre `.product-miniature` es más fiable que la captura.
- Compu & Vision: si la búsqueda no tiene coincidencias claras muestra paginación sin productos; no concluye "no hay". La ficha muestra precio efectivo y con tarjeta (+5%).
- PcByte: la búsqueda une palabras con "o" (cientos de resultados); filtrar `.product-small.col` por el modelo.
- Impacto: URL directa `/search?q=TERMINO` funciona.
- CGS: el buscador devolvió 0 y vació el campo; contar como "No se pudo buscar".

## Fuera de la carpeta
- Pegasus: `pegasus5000.com.pe/busqueda?controller=search&s=TERMINO`; muestra stock. Ojo: "Samsung 990 1TB" (MZ-V9V1T0B) no es el 990 PRO.
- Compudisa (Av. Uruguay 494 tda. 16, Lima): ficha dice "en stock" pero con entrega 12-26 días; tratar como pedido.
- Loginstore: loginstore.com, ficha marca "Agotado" sobre la foto.
- Technology (Av. Trinidad Moran 238, Lince): technology.com.pe.
- Abancay.com.pe: es intermediario (marketplace) con precios que parecen viejos; no recomendar.
- Memory Kings: enlaces de producto antiguos que salen en Google redirigen a la portada; no valen.
- Compu & Vision (carpeta): su buscador no muestra productos agotados como SN850X; buscar "compuvisionperu MODELO" con WebSearch para hallar la ficha.

## Nombres nuevos de SSD
- WD_BLACK ahora se vende como SanDisk Optimus (SN850X = Optimus GX PRO 850X). Buscar con ambos nombres. 2TB sin disipador: SDSP81200TAN-000E0 (antes WDS200T2X0E).
- PlazaVea: `plazavea.com.pe/search/?_query=TERMINO`; los SSD son de vendedor internacional (marketplace), solo referencia.
