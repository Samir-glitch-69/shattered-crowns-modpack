# Directrices de Desarrollo — Shattered Crowns (KubeJS 6 / Forge 1.20.1)

## Contexto del Proyecto

- Modpack: Shattered Crowns
- Versión de Minecraft: 1.20.1
- Modloader: Forge (47.4.29)
- Versión de KubeJS: 6.x (2001.6.x)
- Gestión de dependencias: Packwiz (.pw.toml)

## Reglas Obligatorias de Scripting

1. Eventos de KubeJS 6:
   - Recetas: usar SIEMPRE `ServerEvents.recipes(event => { ... })`.
   - Tags de ítems: usar SIEMPRE `ServerEvents.tags('item', event => { ... })`.
   - Tags de fluidos: usar SIEMPRE `ServerEvents.tags('fluid', event => { ... })`.
   - PROHIBIDO usar `onEvent(...)`, `events.listen(...)` o sintaxis de versiones antiguas / KubeJS 7 (1.21+).

2. Unificación y Tags Comunes:
   - Usar tags comunes de Forge (`#forge:ingots/<material>`, `#forge:plates/<material>`, `#forge:nuggets/<material>`) cuando aplique.
   - Al reemplazar recetas redundantes, usar `event.remove({ output: 'mod:item' })` antes de añadir la nueva.

3. Verificación con ProbeJS y Logs:
   - Cuando exista `.probe/server/`, consultar ahí IDs reales, clases y métodos antes de escribir scripts.
   - Al analizar fallos de arranque o Mixins, revisar `crash-reports/` o `logs/debug.log` (y `diagnosticar.ps1`) sin inventar nombres de `.jar`.
  