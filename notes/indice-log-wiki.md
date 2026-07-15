---
title: "Índice y Log de la Wiki LLM"
tags: [gestion-conocimiento, llm-wiki]
created: 2026-06-27
source: sources/llm-wiki-karpathy.md
---

# Índice y Log de la Wiki LLM

Dos ficheros especiales que ayudan al LLM (y al humano) a navegar la wiki a medida que crece. Sirven propósitos distintos.

## index.md — Catálogo orientado al contenido

- Lista cada página con enlace, resumen de una línea y metadatos opcionales
- Organizado por categorías (entidades, conceptos, fuentes, etc.)
- El LLM lo actualiza en cada INGEST
- En consultas, el LLM lo lee primero para encontrar páginas relevantes, luego profundiza
- Escala bien hasta ~100 fuentes / cientos de páginas sin necesidad de RAG embebido

Truco de parseo: si cada entrada empieza con un prefijo consistente (p.ej. `## [YYYY-MM-DD] ingest | Título`), el log se puede filtrar con herramientas Unix: `grep "^\## \[" log.md | tail -5`

## log.md — Registro cronológico

- Append-only: solo se añaden entradas al final, nunca se editan las existentes
- Registra qué pasó y cuándo: ingests, queries, lint passes
- Da una línea de tiempo de la evolución de la wiki
- Ayuda al LLM a entender qué se ha hecho recientemente

## Cuándo usar cada uno

| Necesidad | Usar |
|-----------|------|
| Encontrar páginas sobre un tema | `index.md` |
| Saber qué fuentes se han procesado | `log.md` |
| Detectar páginas huérfanas (lint) | `index.md` |
| Auditar la historia de cambios | `log.md` |

## Conexiones

- Son parte de [[arquitectura-wiki-llm]]
- Se actualizan en cada [[operaciones-wiki-llm]] (especialmente INGEST)
- Son esenciales para [[llm-wiki-pattern]]

## Fuentes

- `sources/llm-wiki-karpathy.md` — 2026-06-27 — sección "Indexing and logging"
