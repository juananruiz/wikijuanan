---
title: "Casos de Uso de HTML con LLMs"
tags: [tecnologia, html, llm]
created: 2026-06-27
source: sources/html-unreasonable-effectiveness.md
---

# Casos de Uso de HTML con LLMs

Los cinco patrones concretos en los que HTML supera a Markdown como output de LLMs. Ver [[html-outputs-llm]] para el marco teórico.

## 1. Specs, planning y exploración

**Qué**: múltiples enfoques de diseño o planes de implementación en paralelo, presentados visualmente lado a lado.

**Por qué HTML**: permite comparar variantes en un grid, con mockups, flujos de datos y fragmentos de código en un único documento organizado. En Markdown, esa comparación requiere navegar entre ficheros.

**Prompt de ejemplo**: "Dame 6 enfoques de diseño distintos para X, en layout de grid, cada uno con mockup visual y pros/contras."

En lugar de reemplazar el planning, este flujo crea múltiples ficheros HTML para cada etapa: exploración, plan de implementación, mockups UI — guardados como referencias futuras.

## 2. Revisión de código y comprensión

**Qué**: renderizar diffs con anotaciones, flowcharts de módulos, análisis de PRs.

**Por qué HTML**: los diffs con anotaciones al margen, color-coded por severidad, son infinitamente más legibles que texto plano. Los flowcharts en SVG muestran dependencias imposibles de representar en Markdown.

**Prompt de ejemplo**: "Renderiza este diff con anotaciones inline y código de colores por severidad de hallazgo."

## 3. Diseño y prototipos interactivos

**Qué**: prototipos con sliders, controles y animaciones para afinar comportamientos antes de implementar en producción.

**Por qué HTML**: HTML es el canvas expresivo natural para diseño. Los sliders pueden controlar velocidades de animación, colores, tamaños — y el output se puede ajustar en tiempo real sin tocar código de producción.

**Caso típico**: un componente de UI con múltiples variantes de comportamiento — el prototipo HTML permite explorar el espacio de diseño antes de comprometerse con una implementación.

## 4. Reportes, investigación y aprendizaje

**Qué**: sintetizar múltiples fuentes de datos en reportes legibles, explicadores interactivos o slide decks.

**Por qué HTML**: diagramas técnicos en SVG, resúmenes de features con iconografía, informes de incidentes con línea de tiempo visual — todo en un único fichero compartible por enlace.

**Prompt de ejemplo**: "Genera un reporte ejecutivo del incidente de ayer combinando los logs, el timeline de Slack y el ticket de Linear."

## 5. Interfaces de edición personalizadas

**Qué**: editores HTML de fichero único (single-file) para tareas específicas con función de exportación.

**Por qué HTML**: este es el caso más potente para la interactividad bidireccional. El documento no es solo output — es una interfaz que devuelve datos modificados al LLM.

**Ejemplos concretos**:
- Priorización de tickets draggable → exporta el orden como JSON al prompt
- Formulario de configuración de feature flags → exporta la config como YAML
- Editor de system prompts con preview → exporta el prompt afinado

El ciclo es: LLM genera interfaz → humano interactúa → interfaz exporta cambios → LLM ingesta el resultado.

## Conexiones

- Marco teórico en [[html-outputs-llm]]
- Complementa [[html-vs-markdown]] con casos prácticos
- El caso 5 (interfaces de edición) está directamente relacionado con el [[llm-wiki-pattern]] — una wiki podría tener interfaces HTML de edición

## Fuentes

- `sources/html-unreasonable-effectiveness.md` — 2026-05-20 — Thariq Shihipar, Anthropic
- [The Unreasonable Effectiveness of HTML](https://claude.com/blog/using-claude-code-the-unreasonable-effectiveness-of-html) — 2026-05-20
