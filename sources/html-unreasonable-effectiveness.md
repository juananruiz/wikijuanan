# Using Claude Code: The Unreasonable Effectiveness of HTML

**URL:** https://claude.com/blog/using-claude-code-the-unreasonable-effectiveness-of-html  
**Fecha:** 2026-05-20  
**Autor:** Thariq Shihipar, Member of Technical Staff, Anthropic  

---

## Por qué HTML en lugar de Markdown

A medida que Claude se vuelve más capaz, el equipo encontró que Markdown se volvía restrictivo para trabajo complejo. HTML ofrece cinco ventajas clave:

**1. Densidad de información**
HTML transmite información más rica que Markdown: tablas, estilos CSS, ilustraciones SVG, fragmentos de código, elementos interactivos, flujos de trabajo, datos espaciales e imágenes. Evita workarounds ineficientes como diagramas ASCII.

**2. Claridad visual y facilidad de lectura**
Los documentos HTML son más fáciles de navegar que ficheros Markdown extensos. Claude puede organizar la estructura visualmente con pestañas, ilustraciones y enlaces, y crear diseños responsivos.

**3. Facilidad de compartir**
Los ficheros HTML se pueden subir y compartir mediante enlaces. "La probabilidad de que alguien realmente lea tu spec... es mucho mayor si está en HTML."

**4. Interacciones bidireccionales**
HTML permite documentos interactivos donde los usuarios pueden ajustar sliders, modificar diseños y exportar cambios de vuelta a prompts de Claude Code, creando ciclos de retroalimentación más ajustados.

**5. Ingestión de datos**
Claude Code puede ingestar contexto extenso de sistemas de ficheros, MCPs (Slack, Linear), navegadores web e historial git para crear outputs HTML comprehensivos.

## Cómo empezar

No se necesitan conocimientos especiales — simplemente pedir a Claude que "haga un fichero HTML" o "haga un artefacto HTML". La clave es entender la funcionalidad y caso de uso deseados.

## Casos de uso

### Specs, planning y exploración
Generar múltiples enfoques de diseño lado a lado para comparar. Crear planes de implementación exhaustivos con mockups, flujos de datos y fragmentos de código en documentos HTML organizados.

### Revisión de código y comprensión
Usar HTML para renderizar diffs, anotaciones, flowcharts y estructuras de módulos. Renderizar diffs reales con anotaciones al margen y hallazgos con código de colores por severidad.

### Diseño y prototipos
HTML como canvas expresivo. Claude puede crear prototipos interactivos con sliders y controles para ajustar animaciones, botones y comportamientos de componentes antes de implementar en producción.

### Reportes, investigación y aprendizaje
Sintetizar información de múltiples fuentes en reportes HTML legibles, explicadores interactivos o decks de slides. Generar diagramas técnicos, resúmenes de features e informes de incidentes con ilustraciones SVG.

### Interfaces de edición personalizadas
Construir editores HTML de fichero único para tareas específicas: priorización de tickets draggable, formularios de configuración de feature flags, herramientas de tuning de system prompts — con funciones de exportación que devuelven datos a Claude Code.

## FAQ

**¿No es menos eficiente?**
Aunque Markdown usa menos tokens, la expresividad de HTML y la mayor probabilidad de lectura producen mejor output general. Con la ventana de contexto de 1M tokens de Opus 4.7, el aumento de tokens es despreciable.

**¿Cuándo usas Markdown ahora?**
"Honestamente he dejado de usar Markdown casi por completo para todo", aunque reconoce estar "probablemente en el lado maximalista del HTML".

**¿Esto es cómo has reemplazado el planning?**
En lugar de un único plan, se crean múltiples ficheros HTML para diferentes etapas: exploración, planes de implementación, mockups UI — guardados como referencias futuras e inputs de verificación.
