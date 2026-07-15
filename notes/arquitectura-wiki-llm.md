---
title: "Arquitectura de la Wiki LLM"
tags: [gestion-conocimiento, llm-wiki]
created: 2026-06-27
source: sources/llm-wiki-karpathy.md
---

# Arquitectura de la Wiki LLM

El [[llm-wiki-pattern]] se organiza en tres capas. Cada capa tiene un rol distinto y una separación de responsabilidades clara.

## Las tres capas

### Capa 1: Fuentes crudas (`sources/`)

- Colección curada de documentos fuente: artículos, papers, imágenes, datos
- **Inmutables** — el LLM lee pero nunca modifica ni elimina
- Son la fuente de verdad del sistema
- El humano es el curador: decide qué entra

### Capa 2: La wiki (`notes/`)

- Directorio de ficheros Markdown generados por el LLM
- Contiene: resúmenes, páginas de entidades, páginas de conceptos, comparaciones, síntesis
- **El LLM es el dueño de esta capa**: crea páginas, las actualiza, mantiene referencias cruzadas, garantiza consistencia
- El humano lee; el LLM escribe

### Capa 3: El esquema (`CLAUDE.md`)

- Documento de configuración que le dice al LLM cómo está estructurada la wiki
- Define convenciones, flujos de trabajo (ingest, query, lint), reglas de naming
- Es el fichero que hace al LLM un mantenedor disciplinado en lugar de un chatbot genérico
- El humano y el LLM co-evolucionan este fichero con el tiempo

## Tooling recomendado

- **Obsidian** como visor/IDE de la wiki (graph view, Dataview, Marp)
- **Obsidian Web Clipper** para convertir artículos web a Markdown
- **qmd** para búsqueda híbrida BM25/vector cuando la wiki crece
- La wiki es un repo git: historial, ramas y colaboración gratis

## Conexiones

- Es parte de [[llm-wiki-pattern]]
- Soporta las [[operaciones-wiki-llm]]
- Los ficheros especiales se describen en [[indice-log-wiki]]

## Fuentes

- `sources/llm-wiki-karpathy.md` — 2026-06-27 — sección "Architecture"
