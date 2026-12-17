# buscar-hardware

Skill para [Claude Code](https://claude.com/claude-code) que cotiza componentes de PC
en tiendas de Lima (Perú): revisa precio y stock real, verifica compatibilidad con
tu equipo y recomienda dónde comprar.

## El problema

Armar o mejorar una PC en Lima significa abrir más de 20 páginas, una por tienda,
cada una con un buscador distinto, y muchas muestran productos agotados. Esta skill
hace ese recorrido y devuelve una sola tabla para decidir.

## Qué hace

- Lee tus tiendas desde una carpeta de marcadores llamada `Hardware`
- Busca cada producto en cada tienda y después amplía a otras tiendas peruanas
- Distingue entre *en stock*, *agotado*, *consultar* y *no se pudo buscar*
- Abre la ficha para confirmar precio en efectivo, precio con tarjeta y código exacto
- Revisa la compatibilidad con tu PC
- Guarda un historial local para saber si un precio subió o bajó
- **Solo mira:** no compra, no paga y no escribe a las tiendas

## Requisitos

- Windows con PowerShell
- [Claude Code](https://claude.com/claude-code) con la extensión Claude in Chrome
- Edge, Chrome, Brave u Opera, con una carpeta de marcadores llamada `Hardware`

## Instalación

Clona el repositorio dentro de tu carpeta de skills:

```powershell
git clone https://github.com/zZorGh/buscar-hardware "$env:USERPROFILE\.claude\skills\buscar-hardware"
```

Crea el archivo con los datos de tu PC y edítalo:

```powershell
Copy-Item "$env:USERPROFILE\.claude\skills\buscar-hardware\references\mi-pc.example.md" "$env:USERPROFILE\.claude\skills\buscar-hardware\references\mi-pc.md"
```

## Uso

En Claude Code:

```
/buscar-hardware Ryzen 7 5800X3D, B550 Aorus Elite AX V2
```

La respuesta incluye la recomendación, una tabla con tienda, precio, stock y enlace,
el total en efectivo y con tarjeta, y un mensaje listo para enviar a la tienda.

## Cómo está organizado

| Archivo | Para qué sirve |
|---|---|
| `SKILL.md` | Instrucciones y flujo de trabajo |
| `scripts/leer-marcadores.ps1` | Lee solo la carpeta de marcadores indicada, en modo lectura |
| `references/tiendas.md` | Cómo buscar en cada tienda y sus trampas conocidas |
| `references/mi-pc.example.md` | Plantilla con tu equipo y preferencias |
| `historial/precios.example.csv` | Formato del historial de precios |

## Privacidad

`references/mi-pc.md` y el historial de precios se quedan en tu máquina: están en
`.gitignore`. El script lee los archivos de marcadores del navegador, pero solo
muestra los enlaces de la carpeta indicada.

## Limitaciones

- Pensada para tiendas de Lima y precios en soles.
- Las rutas de búsqueda se comprobaron en diciembre de 2026; las webs cambian.
- Algunos buscadores fallan o esconden productos agotados. La skill lo informa en
  vez de asumir que no hay.
- Confirma siempre precio y stock con la tienda antes de pagar.

## Licencia

[MIT](LICENSE)
