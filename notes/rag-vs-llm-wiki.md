---
title: "RAG vs LLM Wiki"
tags: [gestion-conocimiento, ia, llm]
created: 2026-06-27
source: sources/llm-wiki-karpathy.md
---

# RAG vs LLM Wiki

Dos enfoques distintos para usar LLMs con documentos. La mayoría de sistemas (NotebookLM, ChatGPT con ficheros, Perplexity) usan RAG. El [[llm-wiki-pattern]] propone una alternativa acumulativa.

## RAG (Retrieval-Augmented Generation)

El flujo estándar:
1. Se suben documentos a una colección
2. En cada consulta, el LLM recupera fragmentos relevantes
3. El LLM genera una respuesta a partir de esos fragmentos

**Problema**: el LLM redescubre el conocimiento desde cero en cada pregunta. No hay acumulación. Una pregunta que requiere sintetizar 5 documentos obliga al LLM a encontrar y ensamblar los fragmentos cada vez.

## LLM Wiki (enfoque alternativo)

El flujo alternativo:
1. Se añade una fuente nueva
2. El LLM la lee e integra en la wiki existente (no la indexa para recuperarla después)
3. Las preguntas se responden sobre conocimiento ya sintetizado

**Ventaja**: la wiki es un artefacto persistente. Las referencias cruzadas ya existen. Las contradicciones ya están marcadas. La síntesis refleja todo lo leído.

## Comparación directa

| Aspecto | RAG | LLM Wiki |
|---------|-----|----------|
| Síntesis | En cada consulta | Una vez, al ingestar |
| Contradicciones | Se redescubren | Se marcan y persisten |
| Consultas complejas | Múltiples recuperaciones | Lectura directa del wiki |
| Mantenimiento | Automático (indexado) | LLM actualiza activamente |
| Acumulación | No | Sí (compounding) |

## Conexiones

- Es parte de [[llm-wiki-pattern]]
- La alternativa se implementa con [[arquitectura-wiki-llm]]

## Fuentes

- `sources/llm-wiki-karpathy.md` — 2026-06-27 — Karpathy describe esta distinción como la idea central del patrón
