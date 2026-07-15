---
title: "qmd — Motor de Búsqueda Local para la Wiki"
tags: [tecnologia, busqueda, ia, herramientas]
created: 2026-06-27
source: https://github.com/tobi/qmd
---

# qmd — Motor de Búsqueda Local para la Wiki

Motor de búsqueda local para ficheros Markdown con búsqueda híbrida BM25 + vectorial + reranking LLM, todo on-device. Instalado en wikijuanan para buscar sobre [[index]].

## Qué es

- **BM25**: búsqueda por keywords clásica (rápida, sin modelo)
- **Vectorial**: búsqueda semántica por similitud de embeddings
- **Híbrida + reranking**: combina ambas y reordena con un LLM pequeño local
- Corre completamente en local vía `node-llama-cpp` con modelos GGUF
- Índice en `~/.cache/qmd/index.sqlite`

## Configuración en wikijuanan

Colección configurada:
```
qmd://wikijuanan → /Users/juananruiz/dev/wikijuanan/notes/**/*.md
```

Contexto: "Wiki personal de Juanan — notas sobre IA, gestión del conocimiento, patrones LLM y tecnología"

## Comandos habituales

```bash
# Búsqueda por keywords (rápida, sin modelo)
qmd search "llm wiki"

# Búsqueda semántica (requiere embeddings)
qmd vsearch "cómo funciona el patrón de Karpathy"

# Búsqueda híbrida + reranking (mejor calidad, más lenta)
qmd query "diferencias entre RAG y LLM wiki"

# Búsqueda en esta colección concreta
qmd search "html" -c wikijuanan

# Ver documento completo
qmd get "qmd://wikijuanan/llm-wiki-pattern.md"

# Estado del índice
qmd status

# Re-indexar tras añadir páginas
qmd update

# Re-generar embeddings tras cambios
qmd embed
```

## Integración como MCP

Configurado en `~/.claude/settings.json` como MCP server:
```json
"qmd": {
  "command": "qmd",
  "args": ["mcp"]
}
```

Claude Code puede usar las herramientas MCP de qmd directamente: `query`, `get`, `multi_get`, `status`.

## Mantenimiento

Cuando se añaden páginas nuevas a `notes/`:
1. `qmd update` — re-indexa los ficheros nuevos/modificados
2. `qmd embed` — genera embeddings para los nuevos chunks

Los modelos (~334 MB embedding) están en `~/.cache/qmd/models/`.

## Conexiones

- Herramienta de soporte para [[llm-wiki-pattern]]
- Complementa [[indice-log-wiki]] para búsqueda semántica
- Alternativa más potente al grep manual sobre `notes/`; para búsqueda rápida por keyword, [[ripgrep]] es la herramienta de referencia
- Mencionado en [[arquitectura-wiki-llm]] como herramienta opcional del tooling

## Fuentes

- [github.com/tobi/qmd](https://github.com/tobi/qmd) — repositorio oficial
- `sources/llm-wiki-karpathy.md` — 2026-06-27 — mencionado como herramienta recomendada
