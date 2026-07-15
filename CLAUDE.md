# WikiJuanan — Knowledge Base Personal

Sistema de wiki personal mantenida por LLM, inspirado en el modelo de Karpathy.
El LLM hace el trabajo pesado: resumir, enlazar, archivar, auditar.
El humano aporta fuentes, dirige y hace preguntas.

---

## Estructura

```
wikijuanan/
├── notes/      ← páginas wiki en Markdown (mantenidas por LLM)
├── sources/    ← fuentes originales (INMUTABLES — nunca modificar)
├── img/        ← imágenes referenciadas desde notes/
└── html/       ← outputs HTML renderizados, derivados de notes/ (opcional)
```

`html/` contiene versiones HTML enriquecidas de páginas concretas (comparativas
visuales, reportes). Son **outputs derivados**, no la fuente de verdad: la página
canónica siempre vive en `notes/*.md`. Si existe un HTML para un concepto, su nota
Markdown debe existir también y citar el HTML en `## Fuentes`.

### Convención de outputs HTML

Todos los HTML de `html/` comparten un único `html/style.css` y NO llevan estilos
inline. La estética es **minimalista** (inspirada en
thariqs.github.io/html-effectiveness):

- Monocromo: texto casi negro sobre blanco, sin degradados ni bloques de color.
- Tipografía sans-serif de sistema; enlaces en azul sobrio.
- `max-width` ~720px centrado, mucho espacio en blanco, secciones separadas por
  finas líneas grises.
- Cabecera plana (sin banner de color), tablas sin sombras, tarjetas con borde fino.

Reglas:
1. Cada `.html` enlaza la hoja común: `<link rel="stylesheet" href="style.css">`.
2. Nada de `<style>` embebido ni `style="..."` inline.
3. Si un componente nuevo necesita estilo, se añade la clase a `html/style.css`, no
   al documento.

---

## INVARIANTES — Nunca romper

1. **`sources/` es de solo lectura.** El LLM lee fuentes pero NUNCA las modifica ni elimina.
2. **`notes/log.md` es append-only.** Solo se añaden entradas al final, nunca se editan las existentes.
3. **Cada página wiki tiene exactamente un concepto central.** Si hay dos, se divide en dos páginas.
4. **Los wikilinks usan formato `[[nombre-fichero]]`** (sin extensión, kebab-case). Los links rotos son errores.

---

## OPERACIONES

### INGEST — Procesar una fuente nueva

**Cuándo**: El usuario añade un fichero a `sources/` o pega contenido directamente.

**Pasos:**
1. Leer la fuente completa
2. Identificar los 5-15 conceptos clave que merece la pena wiki-ificar
3. Para cada concepto: crear página nueva en `notes/` o actualizar la existente
4. Enlazar cada página nueva/actualizada desde otras páginas relacionadas
5. Actualizar `notes/index.md` con las páginas nuevas o modificadas
6. Añadir entrada en `notes/log.md`:
   ```
   ## [YYYY-MM-DD] ingest | Título de la fuente
   - Páginas creadas: [[concepto-a]], [[concepto-b]]
   - Páginas actualizadas: [[concepto-c]]
   - Contradicciones detectadas: ninguna / descripción si las hay
   ```

### QUERY — Responder una pregunta

**Cuándo**: El usuario pregunta algo sobre el conocimiento acumulado.

**Pasos:**
1. Buscar en `notes/` (no en `sources/`)
2. Responder con referencias explícitas a páginas wiki: `[[concepto]]`
3. Si la respuesta aporta conocimiento nuevo no capturado → actualizar o crear página
4. Añadir entrada en `notes/log.md`:
   ```
   ## [YYYY-MM-DD] query | Resumen de la pregunta
   - Páginas consultadas: [[concepto-a]]
   - Conocimiento nuevo capturado: sí/no
   ```

### LINT — Auditoría periódica

**Cuándo**: El usuario pide `/lint` o hay más de 20 páginas sin auditar.

**Qué revisar:**
- Páginas huérfanas (sin ningún link entrante desde otras páginas)
- Links rotos `[[concepto]]` que no tienen fichero correspondiente
- Contradicciones entre páginas (afirmaciones opuestas sobre el mismo hecho)
- Afirmaciones marcadas como tentativas que deberían confirmarse
- Categorías del índice que han crecido demasiado y necesitan subcategorías

**Output**: Lista priorizada de issues con página afectada y acción recomendada.

**Atajo reproducible**: `./scripts/lint.sh` ejecuta automáticamente las comprobaciones
mecánicas (links rotos, huérfanas, conteo del índice, naming, sección `## Fuentes`).
Devuelve exit 0 si la wiki está limpia. El LLM lo usa como primer paso del LINT y luego
revisa a mano lo que el script no puede juzgar (contradicciones, afirmaciones tentativas,
categorías sobrecargadas).

---

## SCHEMA DE PÁGINAS

### Naming de ficheros
- Kebab-case en español o inglés, consistente con el tema: `inteligencia-artificial.md`
- Sin caracteres especiales ni acentos en el nombre de fichero
- El título dentro del fichero sí puede tener acentos y mayúsculas
- Los ficheros meta empiezan por `_` (p.ej. `_wikilinks-deseados.md`) y se excluyen
  de las comprobaciones de página wiki (huérfanas, schema, front-matter)

### Front-matter (metadatos YAML)

Toda página de concepto empieza con un bloque YAML. `index.md`, `log.md` y los
ficheros meta (`_*`) NO lo llevan. Campos:

- `title` — título legible, entre comillas (puede tener acentos y mayúsculas)
- `tags` — lista de etiquetas en kebab-case sin acentos: `[ia, llm, herramientas]`
- `created` — fecha de creación `YYYY-MM-DD`
- `source` — fuente principal: ruta a `sources/...`, URL, o `semilla`/`nota-personal`

### Plantilla de página wiki

```markdown
---
title: "Título del Concepto"
tags: [categoria, subtema]
created: YYYY-MM-DD
source: sources/nombre-fichero.md
---

# Título del Concepto

Definición o resumen en 1-3 frases. Qué es, por qué importa.

## Aspectos clave

- Punto importante 1
- Punto importante 2

## Detalles / Profundidad

[Sección opcional para conceptos complejos]

## Conexiones

- Relacionado con [[concepto-relacionado]]
- Contrasta con [[concepto-opuesto]]
- Es parte de [[concepto-padre]]
- Contiene [[concepto-hijo]]

## Fuentes

- `sources/nombre-fichero.pdf` — YYYY-MM-DD — nota breve
- [Título artículo web](URL) — YYYY-MM-DD
```

### index.md — Catálogo general

Organizado por categorías temáticas. Se actualiza en cada INGEST.
Formato de cada entrada: `- [[nombre-fichero]] — descripción de una línea`

### log.md — Registro cronológico

Append-only. El registro completo de qué entró en la wiki y cuándo.
Permite auditar el estado del conocimiento en cualquier punto del tiempo.

---

## TIPS PARA EL LLM

- Prioriza la densidad de links sobre la longitud del texto. Una página corta bien enlazada vale más que una página larga aislada.
- Cuando un concepto aparece en una página, siempre usa `[[nombre-fichero]]` si existe su página.
- Las contradicciones no se resuelven silenciosamente — se registran en log.md y se marcan con `> ⚠️ Contradicción detectada con [[otra-pagina]]`.
- Si una fuente contradice una página existente, actualiza la página y añade nota de la contradicción.
