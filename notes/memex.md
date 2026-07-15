---
title: "Memex"
tags: [gestion-conocimiento, historia]
created: 2026-06-27
source: sources/llm-wiki-karpathy.md
---

# Memex

Dispositivo hipotético descrito por Vannevar Bush en su ensayo "As We May Think" (1945). Es el antecedente intelectual del [[llm-wiki-pattern]].

## La visión de Bush

Bush imaginó un escritorio mecanizado donde una persona podría almacenar libros, registros y comunicaciones, y recuperarlos con rapidez y flexibilidad. La característica central: **los "senderos asociativos"** — la capacidad de vincular documentos entre sí siguiendo asociaciones, igual que la mente humana.

La visión era más cercana al [[llm-wiki-pattern]] que a lo que se convirtió la web: **privada, activamente curada, con las conexiones entre documentos tan valiosas como los documentos en sí**.

## El problema que Bush no resolvió

Quién hace el mantenimiento. Construir y mantener los senderos asociativos entre documentos requiere trabajo humano constante. Eso fue lo que impidió que el Memex se volviera práctico.

**El LLM resuelve exactamente este problema**: el coste de mantenimiento es casi cero porque el LLM no se aburre, no olvida actualizar una referencia cruzada y puede tocar 15 ficheros en un solo paso.

## Conexiones

- Es antecedente de [[llm-wiki-pattern]]
- La web resolvió la distribución pero no la curaduría personal ni el mantenimiento
- Relacionado con [[rag-vs-llm-wiki]] (ambos buscan superar la recuperación lineal)
- Comparte la idea de "senderos asociativos" con el [[zettelkasten]] y las [[evergreen-notes]], ambos anteriores o paralelos a la web

## Fuentes

- `sources/llm-wiki-karpathy.md` — 2026-06-27 — sección "Why this works", párrafo final
- Bush, Vannevar. "As We May Think". *The Atlantic*, julio 1945
