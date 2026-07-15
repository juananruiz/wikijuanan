# WikiJuanan

Mi wiki personal basado en [[markdown]] inspirado en [[LLM Wiki de Karpathy]] 

Resumen de lo creado:

- CLAUDE.md — El corazón del sistema. Define las tres operaciones (INGEST / QUERY / LINT), las cuatro invariantes
  no negociables (sources inmutable, log append-only, un concepto por página, wikilinks en kebab-case), la plantilla de
  página, y los tips para el LLM.

-  notes/index.md — Catálogo semilla con las 2 páginas existentes ya indexadas.

- notes/log.md — Primera entrada de log con la inicialización del sistema.

- notes/local-first.md — Convertida al formato wiki con secciones y wikilinks, lista para servir de ejemplo.

Plan de ataque para empezar:
 1. Pon un fichero en sources/ (PDF, artículo, texto)
 2. Dile a Claude: "ingiere sources/nombre-fichero"
 3. Claude crea/actualiza páginas en notes/, actualiza index.md y log.md
 4. Cuando tengas 20+ páginas, pide /lint

## qmd v2.5.3 instalado y funcionando. 

 Resumen de lo que se hizo:

  - Instalado globalmente en /opt/homebrew/bin/qmd
  - Colección wikijuanan apuntando a notes/ con contexto descriptivo
  - Embeddings generados — 14 chunks de 12 documentos en 31s (modelo gemma-300M, 334MB
  descargados)
  - Búsqueda funciona — qmd search "llm wiki" devuelve RAG vs LLM Wiki, Arquitectura,
  LLM Pattern como primeros resultados
  - MCP configurado en ~/.claude/settings.json → reinicia Claude Code para activarlo
  - Página notes/qmd.md creada con todos los comandos de uso

  Cuando añadas páginas nuevas a la wiki, ejecuta qmd update && qmd embed para mantener
  el índice al día.
