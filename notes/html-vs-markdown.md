---
title: "HTML vs Markdown"
tags: [tecnologia, formatos]
created: 2026-06-27
source: html/html-vs-markdown.html
---

# HTML vs Markdown

Comparación entre dos lenguajes de marcado. No hay un ganador absoluto: HTML da
control total y complejidad; Markdown da simplicidad y velocidad. La elección
depende del caso de uso.

## Aspectos clave

- **HTML**: control total del diseño, CSS, interactividad con JavaScript, estándar
  web W3C, accesibilidad nativa (ARIA) y SEO semántico. A cambio: verboso, curva de
  aprendizaje más alta y difícil de leer en crudo.
- **Markdown**: sintaxis simple y legible, escritura rápida, legible en texto plano,
  ideal para versionar con Git. A cambio: control de diseño limitado, interactividad
  mínima y múltiples *flavors* no estandarizados.

## Tabla comparativa

| Aspecto | HTML | Markdown |
|---------|------|----------|
| Curva de aprendizaje | Moderada-pronunciada | Suave y rápida |
| Velocidad de escritura | Lenta | Rápida |
| Legibilidad en crudo | Difícil | Excelente |
| Control de diseño | Total | Limitado |
| Interactividad | Completa (con JS) | Mínima |
| Estándar web | Sí (W3C) | No (varios flavors) |
| Versionable | Aceptable | Excelente |
| Aplicaciones web | Ideal | No recomendado |
| Documentación | Viable | Ideal |

## Casos de uso

- **HTML mejor para**: webs complejas, aplicaciones, e-commerce, plataformas
  interactivas, SaaS.
- **Markdown mejor para**: documentación técnica, blogs, READMEs, notas, wikis,
  contenido de aprendizaje, repositorios Git.
- **Solución híbrida**: escribir en Markdown y convertir a HTML+CSS para presentación.

## Conexiones

- Se extiende en el contexto LLM con [[html-outputs-llm]]
- Los patrones concretos están en [[casos-uso-html-llm]]
- Esta wiki ([[llm-wiki-pattern]]) usa Markdown precisamente por su versionabilidad

## Fuentes

- `html/html-vs-markdown.html` — 2026-06-27 — comparación visual original (output HTML)
