---
title: "Operaciones de la Wiki LLM"
tags: [gestion-conocimiento, llm-wiki]
created: 2026-06-27
source: sources/llm-wiki-karpathy.md
---

# Operaciones de la Wiki LLM

El [[llm-wiki-pattern]] define tres operaciones que el LLM ejecuta sobre la wiki. Cada una tiene un flujo bien definido.

## INGEST — Procesar una fuente nueva

**Cuándo**: se añade un fichero a `sources/` o se pega contenido.

**Flujo:**
1. Leer la fuente completa
2. Identificar 5-15 conceptos clave que merezcan wikificarse
3. Para cada concepto: crear página nueva en `notes/` o actualizar la existente
4. Enlazar cada página nueva/actualizada desde otras páginas relacionadas
5. Actualizar `index.md` con las páginas nuevas o modificadas
6. Añadir entrada en `log.md`

Una sola fuente puede tocar 10-15 páginas wiki. Karpathy prefiere ingestar fuentes de una en una con supervisión, aunque el batch sin supervisión también es válido.

## QUERY — Responder una pregunta

**Cuándo**: el usuario hace una pregunta sobre el conocimiento acumulado.

**Flujo:**
1. Buscar en `notes/` (no en `sources/`)
2. Responder con referencias explícitas a páginas wiki usando `[[concepto]]`
3. Si la respuesta aporta conocimiento nuevo → actualizar o crear página
4. Añadir entrada en `log.md`

Insight clave: **las buenas respuestas se archivan como páginas nuevas**. Una comparación, un análisis, una conexión descubierta — son valiosas y no deben perderse en el historial del chat.

## LINT — Auditoría periódica

**Cuándo**: el usuario lo pide explícitamente o hay más de 20 páginas sin auditar.

**Qué revisar:**
- Páginas huérfanas (sin links entrantes desde otras páginas)
- Links rotos `[[concepto]]` sin fichero correspondiente
- Contradicciones entre páginas
- Afirmaciones tentativas que deberían confirmarse
- Categorías del índice que han crecido demasiado

**Output**: lista priorizada de issues con página afectada y acción recomendada.

## Conexiones

- Es parte de [[llm-wiki-pattern]]
- Se apoya en [[arquitectura-wiki-llm]]
- Usa [[indice-log-wiki]] para navegación y auditoría

## Fuentes

- `sources/llm-wiki-karpathy.md` — 2026-06-27 — sección "Operations"
