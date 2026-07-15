---
title: "Ripgrep (rg)"
tags: [tecnologia, herramientas, busqueda, cli]
created: 2026-06-28
source: sources/ripgrep.md
---

# Ripgrep (rg)

Herramienta de [[cli|línea de comandos]] ultrarrápida para buscar patrones de texto en
archivos. Es una versión moderna, rápida e inteligente de `grep`, pensada para
recorrer bases de código enteras en milisegundos.

## Aspectos clave

- **Velocidad extrema:** escrita en Rust, con aceleración por hardware y un
  algoritmo de búsqueda avanzado. Escanea repositorios masivos en milisegundos.
- **Inteligencia por defecto:** ignora directorios ocultos (`.git`), salta archivos
  binarios y respeta automáticamente las reglas de `.gitignore`.
- **Búsqueda recursiva:** recorre el directorio actual y todas sus subcarpetas sin
  configuración adicional.
- **Multiplataforma:** funciona igual en Linux, macOS y Windows.

## Ejemplos de uso

Se invoca con el comando `rg`:

- Búsqueda básica de "error" en el directorio y subcarpetas: `rg error`
- Excluir una extensión (ignorar `.json`): `rg login --glob "!*.json"`
- Buscar solo en archivos de un tipo (JavaScript): `rg function -t js`

## Conexiones

- Sucesor moderno de `grep`, el patrón de búsqueda manual que mencionan
  [[indice-log-wiki]] y [[qmd]]
- Complementa a [[qmd]]: ripgrep busca por keyword exacta y veloz; qmd añade
  búsqueda semántica (vector + reranking) sobre la wiki

## Fuentes

- `sources/ripgrep.md` — 2026-06-28 — contenido aportado por el usuario
- [github.com/BurntSushi/ripgrep](https://github.com/BurntSushi/ripgrep) — repositorio oficial
