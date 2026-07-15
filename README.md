# WikiJuanan

Base de conocimiento personal mantenida por un LLM, inspirada en el patrón *LLM Wiki* descrito por [Andrej Karpathy](https://karpathy.ai/) en su documento ["LLM Wiki"](https://github.com/karpathy/llm-wiki).

---

## La idea

La mayoría de los sistemas con LLMs y documentos funcionan como RAG: subes ficheros, el modelo recupera fragmentos relevantes en cada consulta y genera una respuesta. El conocimiento no se acumula — se redescubre desde cero en cada pregunta.

Esta wiki funciona de otra manera. En lugar de recuperar documentos crudos, el LLM **construye y mantiene de forma incremental** una colección estructurada de páginas Markdown interconectadas. Cuando llega una fuente nueva, el LLM la lee, extrae los conceptos clave y los integra en la wiki existente: crea páginas, actualiza las que ya existen, enlaza conceptos relacionados y señala contradicciones. El conocimiento se *compila una vez* y se mantiene actualizado.

**La diferencia clave:** la wiki es un artefacto persistente y acumulativo. Las conexiones entre conceptos ya están hechas. Las contradicciones ya están señaladas. La síntesis ya refleja todo lo leído hasta ahora.

El humano nunca (o casi nunca) escribe la wiki directamente. Aporta fuentes, dirige el análisis y hace las preguntas correctas. El LLM hace el trabajo pesado: resumir, enlazar, archivar y mantener la consistencia.

> *"The LLM is the programmer, the wiki is the codebase, and Obsidian is the IDE. You are the product manager."*
> — Andrej Karpathy

---

## Arquitectura

El sistema tiene tres capas con responsabilidades separadas:

```
wikijuanan/
├── sources/    ← fuentes originales (INMUTABLES — solo lectura)
├── notes/      ← wiki en Markdown (mantenida por el LLM)
│   ├── index.md    ← catálogo general de todas las páginas
│   └── log.md      ← registro cronológico append-only
├── html/       ← outputs HTML derivados de notes/ (opcional)
├── img/        ← imágenes referenciadas desde notes/
├── scripts/    ← herramientas de auditoría
└── CLAUDE.md   ← instrucciones del sistema para el LLM
```

### Capa 1 — Fuentes (`sources/`)

Documentos originales: artículos, papers, transcripciones, notas. Son **inmutables** — el LLM los lee pero nunca los modifica. Son la fuente de verdad del sistema.

### Capa 2 — Wiki (`notes/`)

Ficheros Markdown generados y mantenidos por el LLM. Cada página cubre exactamente un concepto central y sigue una plantilla con front-matter YAML, secciones fijas y wikilinks en formato `[[nombre-fichero]]`.

### Capa 3 — Esquema (`CLAUDE.md`)

El fichero de configuración que convierte al LLM en un mantenedor disciplinado. Define las operaciones disponibles, las invariantes que nunca se rompen y las convenciones de naming. El humano y el LLM co-evolucionan este fichero con el tiempo.

---

## Manual de uso

### Requisitos

- [Claude Code](https://claude.ai/code) (u otro agente LLM con acceso al sistema de ficheros)
- [Obsidian](https://obsidian.md/) recomendado como visor (graph view, navegación por wikilinks)
- Opcional: [qmd](https://github.com/karpathy/qmd) para búsqueda híbrida BM25/vector cuando la wiki crece

### Operación INGEST — Añadir una fuente nueva

1. Guarda el documento en `sources/` (PDF, Markdown, texto plano)
2. Di al agente: `"Ingiere sources/nombre-fichero"`  
   O pega el contenido directamente en el chat: `"Ingiere [contenido pegado]"`
3. El LLM identificará 5-15 conceptos clave, creará o actualizará páginas en `notes/`, las enlazará entre sí y con páginas existentes, y actualizará `index.md` y `log.md`

Una sola fuente puede tocar 10-15 páginas. Mejor ingestar fuentes de una en una con supervisión que en batch sin ella.

### Operación QUERY — Hacer una pregunta

Di al agente cualquier pregunta sobre el conocimiento acumulado:

```
¿Qué diferencia hay entre RAG y el patrón LLM Wiki?
¿Qué sé sobre pensamiento crítico aplicado a la IA?
Compara las técnicas de memorización que tengo en la wiki
```

El agente buscará en `notes/` (no en `sources/`), responderá con referencias explícitas a páginas (`[[concepto]]`) y, si la respuesta aporta conocimiento nuevo, creará o actualizará una página para no perderlo en el historial del chat.

### Operación LINT — Auditoría de la wiki

Cuando la wiki tenga 20+ páginas o quieras una revisión de calidad:

```bash
./scripts/lint.sh
```

El script detecta automáticamente:
- Links rotos (`[[concepto]]` sin fichero correspondiente)
- Páginas huérfanas (sin ningún link entrante)
- Discrepancia entre el conteo en `index.md` y los ficheros reales
- Naming inválido (espacios o mayúsculas en nombres de fichero)
- Páginas sin sección `## Fuentes`

Devuelve `exit 0` si la wiki está limpia. Tras el script, el agente revisa lo que el script no puede juzgar: contradicciones entre páginas, afirmaciones tentativas, categorías sobrecargadas.

---

## Formato de las páginas

Toda página de concepto sigue esta plantilla:

```markdown
---
title: "Título del Concepto"
tags: [categoria, subtema]
created: YYYY-MM-DD
source: sources/nombre-fichero.md
---

# Título del Concepto

Definición en 1-3 frases.

## Aspectos clave

- Punto importante 1
- Punto importante 2

## Conexiones

- Relacionado con [[concepto-relacionado]]
- Contrasta con [[concepto-opuesto]]

## Fuentes

- `sources/nombre-fichero.md` — YYYY-MM-DD — nota breve
```

**Convenciones:**
- Nombres de fichero en kebab-case, sin acentos ni caracteres especiales: `inteligencia-artificial.md`
- El título dentro del fichero sí puede tener acentos y mayúsculas
- Los ficheros meta empiezan por `_` y se excluyen de las comprobaciones de lint
- `index.md` y `log.md` no llevan front-matter YAML

---

## Invariantes del sistema

Cuatro reglas que nunca se rompen:

1. **`sources/` es de solo lectura.** El LLM lee pero nunca modifica ni elimina fuentes.
2. **`notes/log.md` es append-only.** Solo se añaden entradas al final, nunca se editan las existentes.
3. **Cada página tiene exactamente un concepto central.** Si hay dos, se divide en dos páginas.
4. **Los wikilinks usan `[[nombre-fichero]]`** (sin extensión, kebab-case). Los links rotos son errores.

---

## Herramientas opcionales

### qmd — Búsqueda semántica local

Cuando la wiki supera las 50 páginas, la búsqueda por texto plano se queda corta. [qmd](https://github.com/karpathy/qmd) añade búsqueda híbrida BM25/vector sobre `notes/`:

```bash
# Actualizar índice tras añadir páginas
qmd update && qmd embed

# Buscar
qmd search "metacognición uso de IA"
```

La colección `wikijuanan` apunta a `notes/` con un contexto descriptivo para mejorar la relevancia.

### Obsidian

Abre la carpeta `wikijuanan/` como vault en Obsidian para navegar la wiki con:
- **Graph view** — visualiza la red de conexiones entre conceptos
- **Backlinks** — descubre qué páginas enlazan a la que estás leyendo
- **Dataview** — consultas sobre el front-matter YAML

---

## Inspiración y referencias

- **[LLM Wiki](https://github.com/karpathy/llm-wiki)** — Andrej Karpathy — el documento original que describe el patrón
- **[Zettelkasten](https://en.wikipedia.org/wiki/Zettelkasten)** — Niklas Luhmann — el antecedente analógico: 90.000 fichas interconectadas en 40 años
- **[Evergreen Notes](https://notes.andymatuschak.org/Evergreen_notes)** — Andy Matuschak — notas orientadas a un concepto, diseñadas para acumularse
- **[Memex](https://en.wikipedia.org/wiki/Memex)** — Vannevar Bush (1945) — la visión original de una máquina de conocimiento personal

---

*82 páginas indexadas — última actualización: 2026-07-15*
