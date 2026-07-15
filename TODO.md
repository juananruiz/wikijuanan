# TODO — Auditoría de conformidad WikiJuanan

> Revisión realizada el **2026-06-27** contra las especificaciones de `CLAUDE.md`
> (invariantes, schema de páginas, naming, operaciones).
>
> **Estado general:** la wiki está **mayormente conforme**. El núcleo de ingests
> (patrón Karpathy + HTML) está bien estructurado, densamente enlazado y sigue la
> plantilla. Los problemas se concentran en ficheros de borde y en enlaces a
> páginas que aún no se han creado.

---

## ✔️ RESUELTO (2026-06-27) — Prioridad alta

Los tres fallos 🔴 se corrigieron. Verificado con grep: **0 links rotos, 0 huérfanos**.

- **#1** Creado `notes/html-vs-markdown.md` (resuelve los 6 links rotos).
- **#2** Creados `privacidad-digital.md`, `cloud-first.md`, `crdt.md` (links de local-first resueltos).
- **#3** INGEST de la nota midudev: renombrada a `modelos-midudev-opencode.md` con
  plantilla; creadas `opencode.md` y `midudev.md`; indexada y registrada en log.
- Efecto colateral: **#4** (huérfana) y **#5** (conteo de index, ahora 17) también resueltos.

**Prioridad media también resuelta (2026-06-27):**
- **#6** `local-first.md`: sección `## Recursos` → `## Fuentes` (con fecha).
- **#7** `html/` documentado en `CLAUDE.md` como capa de outputs derivados.
- qmd reindexado y embeddings regenerados (8 nuevas, 1 eliminada, 10 chunks).

Todo el bloque 🔴 y 🟡 queda cerrado. Solo restan las mejoras 🟢 opcionales.
Detalle histórico abajo.

---

## 🔴 Prioridad alta — Invariantes rotos *(resueltos, ver arriba)*

Estos violan directamente las INVARIANTES del `CLAUDE.md` ("los links rotos son
errores", naming, plantilla).

### 1. Link roto `[[html-vs-markdown]]` (×6 referencias)

- **Problema:** 6 páginas enlazan a `[[html-vs-markdown]]`, pero **no existe**
  `notes/html-vs-markdown.md`. El contenido vive como `html/html-vs-markdown.html`,
  fuera de `notes/`. Referenciado desde `index.md`, `html-outputs-llm.md` y
  `casos-uso-html-llm.md`.
- **Causa:** la entrada del `log.md` (init) dice que se indexó como página
  pre-existente, pero quedó como HTML, no como nota Markdown.
- **Acción recomendada:** crear `notes/html-vs-markdown.md` siguiendo la plantilla
  (puede derivarse del HTML existente), o bien quitar los wikilinks si el HTML no
  forma parte de la wiki. Recomendado: **crear la nota** — ya hay 6 links esperándola.

### 2. Links rotos en `local-first.md` (×3)

- **Problema:** `local-first.md` enlaza a `[[privacidad-digital]]`, `[[cloud-first]]`
  y `[[crdt]]`, ninguno de los cuales tiene fichero.
- **Acción recomendada:** crear las 3 páginas stub (aunque sean cortas) o eliminar
  los wikilinks hasta que existan. Recomendado: crearlas — son conceptos legítimos
  y densificarían el grafo.

### 3. Nota cruda `Modelos midudev para opencode.md` — naming + plantilla

- **Problema:** viola varias reglas a la vez:
  - **Naming inválido:** tiene espacios y mayúsculas. La invariante exige
    kebab-case sin acentos → debería ser `modelos-midudev-opencode.md`.
  - **No sigue la plantilla:** sin definición de 1-3 frases, sin secciones,
    sin `## Fuentes`, sin `## Conexiones`. Es contenido pegado en bruto.
  - **Links rotos:** `[[midudev]]` y `[[opencode]]` no existen.
- **Acción recomendada:** ejecutar una operación **INGEST** real sobre esta nota:
  renombrar a kebab-case, reescribir con plantilla, crear/enlazar `[[opencode]]`
  y `[[midudev]]`, añadirla a `index.md` y registrar en `log.md`.

---

## 🟡 Prioridad media — Consistencia

### 4. `Modelos midudev para opencode.md` es huérfana

- **Problema:** 0 links entrantes y **no aparece en `index.md`**. Invisible para
  la navegación y para futuras queries.
- **Acción recomendada:** se resuelve con la acción #3 (al hacer el INGEST se
  enlaza e indexa).

### 5. `index.md` — conteo inconsistente

- **Problema:** el pie dice "11 páginas indexadas", pero:
  - Cuenta `[[html-vs-markdown]]`, que **no existe** como `.md`.
  - **Omite** `Modelos midudev para opencode.md`, que sí está en `notes/`.
- **Acción recomendada:** recalcular tras resolver #1 y #3, y mantener el conteo
  sincronizado con `ls notes/*.md`.

### 6. `local-first.md` usa `## Recursos` en vez de `## Fuentes`

- **Problema:** la plantilla del schema define la sección final como `## Fuentes`.
  Esta página usa `## Recursos`, rompiendo la consistencia de schema.
- **Acción recomendada:** renombrar la sección a `## Fuentes` (el contenido —el
  enlace a awesome-local-first— es válido).

### 7. Directorio `html/` fuera de la estructura documentada

- **Problema:** `CLAUDE.md` define la estructura como `notes/` + `sources/` + `img/`.
  Existe un `html/` (con `html-vs-markdown.html` y `local-first.html`) no descrito.
- **Acción recomendada:** decidir su rol y documentarlo en `CLAUDE.md`, p.ej. como
  capa de "outputs renderizados" derivados de `notes/`. Relacionado con #1.

---

## 🟢 Mejoras a futuro — ✔️ IMPLEMENTADAS (2026-06-28)

- ✅ **Script de LINT automatizado:** creado `scripts/lint.sh` (links rotos, huérfanas,
  conteo de index, naming, sección `## Fuentes`). Exit 0 = limpio. Documentado en CLAUDE.md.
- ✅ **Front-matter YAML en las páginas:** las 16 páginas de concepto llevan
  `title`, `tags`, `created`, `source`. Esquema definido en la plantilla del CLAUDE.md.
  `index.md`, `log.md` y los meta `_*` quedan exentos.
- ✅ **Re-indexar qmd:** ejecutado (`qmd update && qmd embed`).
- ✅ **Sección "Inteligencia Artificial" del index:** estrenada con `[[opencode]]` y
  `[[modelos-midudev-opencode]]`.
- ✅ **Lista de wikilinks "deseados":** creado `notes/_wikilinks-deseados.md` (fichero meta).
- ✅ **Convención para outputs HTML:** `html/style.css` minimalista compartido (estilo
  thariqs); los 2 HTML reestilizados sin estilos inline; convención en CLAUDE.md.

> Quedan como ideas abiertas (no urgentes): migrar progresivamente otras notas a HTML,
> y crear las páginas listadas en `_wikilinks-deseados.md` cuando interese.

---

## ✅ Lo que está bien (no tocar)

- Núcleo Karpathy (`llm-wiki-pattern`, `rag-vs-llm-wiki`, `arquitectura-wiki-llm`,
  `operaciones-wiki-llm`, `indice-log-wiki`, `memex`): plantilla correcta, densamente
  enlazado, con fuentes citadas.
- Núcleo HTML (`html-outputs-llm`, `casos-uso-html-llm`): bien estructurado y
  conectado (su único defecto es depender de `[[html-vs-markdown]]`, ver #1).
- `qmd.md`: completo, con comandos y configuración real.
- `log.md`: append-only y bien formado.
- `sources/`: intacto (invariante de solo-lectura respetada).

> Nota: los `[[concepto]]` que aparecen en `operaciones-wiki-llm.md` **no** son
> links rotos — son ejemplos de sintaxis dentro de la documentación de la operación.
