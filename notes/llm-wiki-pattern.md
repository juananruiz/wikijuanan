---
title: "LLM Wiki Pattern"
tags: [gestion-conocimiento, llm-wiki, ia]
created: 2026-06-27
source: sources/llm-wiki-karpathy.md
---

# LLM Wiki Pattern

Patrón para construir bases de conocimiento personal donde un LLM mantiene de forma incremental una wiki estructurada de ficheros Markdown, en lugar de redescubrir el conocimiento desde cero en cada consulta (como hace RAG).

## Idea central

La diferencia clave respecto a [[rag-vs-llm-wiki]]: **la wiki es un artefacto persistente y acumulativo**. Cuando se añade una nueva fuente, el LLM no la indexa para recuperarla después — la lee, extrae el conocimiento clave y lo integra en la wiki existente: actualiza páginas de entidades, revisa resúmenes de conceptos, señala contradicciones. El conocimiento se *compila una vez* y se mantiene actualizado.

El humano nunca (o rara vez) escribe la wiki directamente. El LLM hace todo el trabajo pesado: resumir, enlazar, archivar y mantener consistencia. El humano aporta fuentes, dirige el análisis y hace las preguntas correctas.

## Analogía práctica

El LLM es el programador, la wiki es el código, y Obsidian (u otro visor de Markdown) es el IDE. El humano es el product manager: decide qué fuentes entran y qué preguntas se hacen.

## Aspectos clave

- **Compounding**: cada fuente añadida enriquece el conjunto, las conexiones ya están hechas
- **Cero mantenimiento humano**: el LLM actualiza referencias cruzadas, detecta contradicciones, mantiene consistencia
- **Consultas sobre síntesis**: las respuestas se generan sobre conocimiento ya sintetizado, no sobre fragmentos crudos
- **Exploración compuesta**: las respuestas valiosas se archivan como páginas nuevas, no se pierden en el historial del chat

## Casos de uso

- **Personal**: objetivos, salud, psicología, diario, artículos de autoconocimiento
- **Investigación**: leer papers durante semanas y construir una tesis evolutiva
- **Lectura de un libro**: un wiki compañero por capítulo (como las fan wikis de Tolkien)
- **Empresa/equipo**: wiki interna alimentada por Slack, transcripciones de reuniones, documentos de proyecto
- **Análisis competitivo, viajes, cursos, hobbies**: cualquier acumulación de conocimiento en el tiempo

## Conexiones

- Contrasta con [[rag-vs-llm-wiki]]
- Se implementa con [[arquitectura-wiki-llm]]
- Usa las [[operaciones-wiki-llm]] (ingest, query, lint)
- Tiene antecedente histórico en [[memex]]
- Los ficheros especiales [[indice-log-wiki]] son esenciales para la navegación
- Comparte fundamento de diseño con las [[evergreen-notes]]: páginas orientadas a un concepto y densamente enlazadas; la diferencia es que aquí el LLM hace el trabajo de mantenimiento en vez del humano

## Fuentes

- `sources/llm-wiki-karpathy.md` — 2026-06-27 — documento original de Andrej Karpathy
