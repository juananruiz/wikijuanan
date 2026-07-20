# WikiJuanan — Log de Actividad

Registro cronológico append-only. No modificar entradas existentes.

---

## [2026-06-27] init | Inicialización de la wiki

- Sistema wiki inicializado con estructura notes/ + sources/ + img/
- CLAUDE.md del proyecto creado con operaciones ingest/query/lint
- Páginas pre-existentes indexadas: [[html-vs-markdown]], [[local-first]]
- Páginas creadas: index.md, log.md (archivos semilla)

## [2026-06-27] setup | qmd instalado y configurado como motor de búsqueda

- qmd v2.5.3 instalado globalmente via npm
- Colección `wikijuanan` configurada → `notes/**/*.md`
- Embeddings generados para 12 documentos (modelo gemma-300M, 334MB)
- MCP server añadido a `~/.claude/settings.json`
- Página creada: [[qmd]]
- ISC-A: ningún fichero existente modificado

## [2026-06-27] ingest | The Unreasonable Effectiveness of HTML — Shihipar (Anthropic)

- Páginas creadas: [[html-outputs-llm]], [[casos-uso-html-llm]]
- Páginas actualizadas: [[index]] (2 nuevas entradas en "Tecnología y Programación")
- Fuente guardada: `sources/html-unreasonable-effectiveness.md`
- Contradicciones detectadas: ninguna (complementa [[html-vs-markdown]] sin solaparse)

## [2026-06-27] ingest | LLM Wiki — Karpathy

- Páginas creadas: [[llm-wiki-pattern]], [[rag-vs-llm-wiki]], [[arquitectura-wiki-llm]], [[operaciones-wiki-llm]], [[indice-log-wiki]], [[memex]]
- Páginas actualizadas: [[index]] (añadida sección Gestión del Conocimiento con 6 entradas)
- Contradicciones detectadas: ninguna

## [2026-06-27] lint | Auditoría de conformidad → TODO.md

- Revisión completa contra invariantes y schema de CLAUDE.md
- Detectados: 4 links rotos reales, 1 huérfana, naming inválido, conteo de index erróneo
- Output: TODO.md en la raíz con issues priorizados y mejoras

## [2026-06-27] fix+ingest | Corrección de los 3 fallos de prioridad alta del TODO

- Páginas creadas: [[html-vs-markdown]] (resuelve 6 links rotos), [[privacidad-digital]], [[cloud-first]], [[crdt]], [[modelos-midudev-opencode]], [[opencode]], [[midudev]]
- Renombrada: "Modelos midudev para opencode.md" → [[modelos-midudev-opencode]] (kebab-case + plantilla)
- Páginas actualizadas: [[index]] (3 entradas en Tecnología, sección IA estrenada, 1 en Otros, conteo 11→17)
- Links rotos resueltos: [[html-vs-markdown]], [[cloud-first]], [[crdt]], [[privacidad-digital]], [[midudev]], [[opencode]]
- Contradicciones detectadas: ninguna

## [2026-06-28] query | Fibonacci y la proporción áurea — artículo de elaboración propia

- Páginas creadas: [[fibonacci]], [[proporcion-aurea]]
- Páginas actualizadas: [[index]] (nueva categoría "Matemáticas y Ciencia", conteo 19→21)
- Pendiente: `qmd update && qmd embed` cuando el usuario finalice edición
- Contradicciones detectadas: ninguna

## [2026-06-28] ingest | Ser consciente no es lo mismo que pensar — Jon Kabat-Zinn

- Fuente guardada: `sources/kabat-zinn-vivir-plenitud-citas.md`
- Páginas creadas: [[conciencia-vs-pensamiento]], [[jon-kabat-zinn]]
- Páginas actualizadas: [[index]] (nueva categoría "Mente y Conciencia", conteo 17→19)
- Contradicciones detectadas: ninguna

## [2026-06-28] mejoras | Implementación de las mejoras 🟢 del TODO

- Creado `scripts/lint.sh` (auditoría LINT reproducible) — documentado en CLAUDE.md
- Front-matter YAML (title/tags/created/source) añadido a las 16 páginas de concepto
- Plantilla y convención de front-matter añadidas al SCHEMA de CLAUDE.md
- Creado fichero meta `_wikilinks-deseados.md` (registro de enlaces pendientes)
- Convención de outputs HTML + `html/style.css` minimalista (estilo thariqs)
- Reestilizados `html/html-vs-markdown.html` y `html/local-first.html` (sin estilos inline)
- qmd reindexado tras los cambios
- Contradicciones detectadas: ninguna

## [2026-06-28] lint | Auditoría de la wiki

- Script: 1 link roto detectado (`[[línea de comandos]]` en [[ripgrep]])
- Resolución: creada página [[cli]] en lugar de eliminar el wikilink
- Páginas actualizadas: [[index]] (conteo 25→26), [[ripgrep]] (link corregido a [[cli]])
- Revisión manual: sin contradicciones, sin afirmaciones tentativas, categorías equilibradas

## [2026-06-28] html | Versiones didácticas HTML — serie Ollama

- Creados: `html/ollama.html`, `html/llama-cpp.html`, `html/gguf.html`
- Ilustraciones SVG: arquitectura de 3 capas, flujo de inferencia, soporte hardware, SIMD, KV Cache, tabla de cuantización, split GPU/CPU
- Derivados de: [[ollama]], [[llama-cpp]], [[gguf]]
- Actualizaciones CSS: bloques `.terminal`, `.diagram`, `.cmd-anatomy`, `.callout` añadidos a `html/style.css`

## [2026-06-28] ingest | Ollama — ejecución local de LLMs

- Fuente guardada: `sources/ollama.md`
- Páginas creadas: [[ollama]], [[llama-cpp]], [[gguf]]
- Páginas actualizadas: [[index]] (3 entradas en Inteligencia Artificial, conteo 22→25)
- Conceptos clave: arquitectura 3 capas (cliente→daemon→llama.cpp), cuantización GGUF, KV Cache, streaming, Modelfiles
- Contradicciones detectadas: ninguna

## [2026-06-28] ingest | Ripgrep (rg) — herramienta CLI de búsqueda

- Fuente guardada: `sources/ripgrep.md`
- Páginas creadas: [[ripgrep]]
- Páginas actualizadas: [[index]] (entrada en Tecnología, conteo 21→22), [[qmd]] (enlace entrante)
- Concepto central único: ripgrep (no procede fragmentar en más páginas)
- Contradicciones detectadas: ninguna

## [2026-07-08] ingest | Las supergallinas — selección grupal (UNAM Global)

- Fuente guardada: `sources/supergallinas.md`
- Páginas creadas: [[seleccion-grupal]]
- Páginas actualizadas: [[index]] (entrada en "Matemáticas y Ciencia", conteo 26→27)
- Concepto central: la selección grupal como alternativa a la selección individual; experimento de William Muir (1996)
- Contradicciones detectadas: ninguna

## [2026-07-09] ingest | Habilidades Cognitivas — artículo (ingesta directa)

- Páginas creadas: [[habilidades-cognitivas]], [[atencion]], [[memoria]], [[percepcion]], [[procesamiento-informacion]], [[razonamiento]], [[lenguaje-cognitivo]], [[funcion-ejecutiva]]
- Páginas actualizadas: [[index]] (nueva categoría "Cognición y Psicología" con 8 entradas, conteo 27→35)
- Wikilink deseado registrado: [[taxonomias-cognitivas-bloom]] en `_wikilinks-deseados.md`
- Contradicciones detectadas: ninguna

## [2026-07-09] ingest | Why Tacit Knowledge is More Important Than Deliberate Practice (Cedric Chin, Commoncog)

- Fuente guardada: `sources/tacit-knowledge-is-a-real-thing.md`
- Páginas creadas: [[conocimiento-tacito]], [[practica-deliberada]], [[aprendizaje-naturalista-de-decisiones]], [[sistemas-expertos]], [[transmisionismo]], [[gary-klein]]
- Páginas actualizadas: [[index]] (nueva categoría "Aprendizaje y Expertise" con 6 entradas, conteo 35→41)
- Concepto central: el conocimiento tácito no puede transmitirse solo con palabras; se contrasta con la práctica deliberada (Ericsson) y se conecta con el fracaso histórico de los sistemas expertos y el campo NDM (Gary Klein)
- Contradicciones detectadas: ninguna

## [2026-07-09] ingest | How We Might Learn (Andy Matuschak)

- Fuente guardada: `sources/how-we-might-learn.md`
- Páginas creadas: [[andy-matuschak]], [[aprendizaje-implicito-vs-guiado]], [[inmersion-tractable]], [[medio-mnemonico]], [[quantum-country]], [[repeticion-espaciada]], [[critica-chatbot-tutores]]
- Páginas actualizadas: [[index]] (nueva sub-sección en "Aprendizaje y Expertise", 7 entradas, conteo 41→48), [[transmisionismo]] (corregido wikilink roto a [[andy-matuschak]] y enlace nuevo), [[conocimiento-tacito]] (enlace nuevo a [[critica-chatbot-tutores]]), [[memoria]] (enlace nuevo a [[repeticion-espaciada]])
- Concepto central: síntesis entre aprendizaje implícito y guiado mediante IA ("inmersión tractable"); memoria y repetición espaciada como condición para que el aprendizaje "funcione de verdad"; crítica al framing de chatbot tutor
- Contradicciones detectadas: ninguna

## [2026-07-09] ingest | Evergreen notes (Andy Matuschak)

- Fuente guardada: `sources/evergreen-notes.md`
- Páginas creadas: [[evergreen-notes]], [[notas-atomicas]], [[zettelkasten]]
- Páginas actualizadas: [[index]] (nuevas entradas en "Gestión del Conocimiento", conteo 48→51), [[andy-matuschak]] (nueva sección de trabajo sobre evergreen notes), [[llm-wiki-pattern]] (enlace nuevo), [[memex]] (enlace nuevo a zettelkasten/evergreen-notes)
- Wikilinks deseados registrados: `notas-orientadas-a-concepto`, `notas-densamente-enlazadas`, `ontologias-asociativas-vs-taxonomias`, `escribir-para-uno-mismo`, `bandeja-entrada-lecturas`, `bandeja-notas-transitorias`, `estrategia-ejecutable-escritura`, `taxonomia-tipos-de-notas` (principios e infraestructura de evergreen notes mencionados pero sin contenido propio en esta fuente)
- Concepto central: las notas evergreen se escriben para acumularse y evolucionar entre proyectos; el principio de atomicidad (una nota, un concepto, completo) es análogo a la separación de responsabilidades en software y a la propia INVARIANTE de esta wiki
- Contradicciones detectadas: ninguna

## [2026-07-09] ingest | Links between notes — Andy Matuschak (notes.andymatuschak.org)

- Fuente guardada: `sources/matuschak-links-between-notes.md`
- Páginas creadas: [[enlaces-entre-notas]], [[codificacion-elaborativa]], [[ontologias-asociativas]]
- Páginas actualizadas: [[evergreen-notes]] (enlace a páginas nuevas), [[repeticion-espaciada]] (conexión con enlazar como repaso orgánico), [[andy-matuschak]] (nueva fuente), [[index]] (3 entradas nuevas), [[_wikilinks-deseados]] (`ontologias-asociativas-vs-taxonomias` resuelta)
- Contradicciones detectadas: ninguna

## [2026-07-09] ingest | Método Karpathy — 3 capas para trabajar con IA (YouTube)

- Fuente: https://www.youtube.com/watch?v=V_VN213mfwc — Álvaro Morales (Automatizado), transcripción pegada directamente
- Páginas creadas: [[metodo-karpathy-ia]], [[spec-ia]], [[verificador-ia]], [[entorno-ia]]
- Páginas actualizadas: [[index]] (4 entradas nuevas en "Inteligencia Artificial", conteo 51→55)
- Concepto central: el método de Karpathy para trabajar con Claude se estructura en 3 capas (Spec, Verificador, Entorno); la meta-lección es que puedes externalizar el pensamiento pero no la comprensión
- Contradicciones detectadas: ninguna — diferente del [[llm-wiki-pattern]] (también de Karpathy pero sobre gestión de conocimiento, no sobre cómo dirigir agentes IA)

## [2026-07-12] ingest | Los consejos de William Zinsser para escribir claro (Fronterad)

- Fuente: https://www.fronterad.com/los-consejos-de-william-zinsser-para-escribir-claro/ — Jaime G. Mora, ingesta directa (sin fichero en sources/)
- Páginas creadas: [[william-zinsser]], [[on-writing-well]], [[escritura-clara]], [[reescritura]], [[voz-activa]], [[entradilla]], [[parrafos-cortos]], [[estilo-autentico]], [[credibilidad-del-escritor]]
- Páginas actualizadas: [[index]] (nueva categoría "Escritura y Comunicación" con 9 entradas; conteo corregido a 58→67, el índice arrastraba un desfase previo de 55 cuando ya había 58 páginas reales)
- Concepto central: la claridad como prioridad absoluta del escritor (Zinsser, *On Writing Well*); la reescritura como esencia del oficio, no el primer borrador; el estilo se revela escribiendo, no se impone
- Contradicciones detectadas: ninguna

## [2026-07-12] ingest | You're Reading Books Wrong — The Koe Cast (podcast)

- Fuente primaria: https://thedankoe.com/letters/how-to-remember-everything-you-read-with-ai/ — Dan Koe — 2025-04-12 (artículo relacionado; podcast sin transcripción pública por DRM de Spotify)
- Fuente original: https://creators.spotify.com/pod/profile/the-koe-cast/episodes/Youre-Reading-Books-Wrong-A-System-To-Remember-Everything-You-Read-e31ovi0 — 2025-04-20
- Páginas creadas: [[lectura-profunda]], [[tecnica-feynman]], [[escritura-para-aprender]]
- Páginas actualizadas: [[index]] (3 entradas en "Aprendizaje y Expertise", conteo 64→67)
- Concepto central: leer no es para memorizar hechos sino para cambiar identidad; el ciclo consumo→digestión→escritura es lo que convierte la lectura en aprendizaje real
- Contradicciones detectadas: ninguna — los conceptos se conectan con [[codificacion-elaborativa]], [[repeticion-espaciada]], [[transmisionismo]], [[evergreen-notes]] ya existentes

## [2026-07-13] lint | Corrección de links rotos y páginas huérfanas de referencia

- Script: 5 links rotos detectados (`[[darwinismo clásico]]`, `[[meditación]]`, `[[Michael Nielsen]]`, `[[niklas-luhman]]`, `[[taxonomias-cognitivas-bloom]]`) — naming inválido (espacios, tildes, mayúsculas, typo) o pendientes de crear
- Páginas creadas (con búsqueda web de referencias): [[darwinismo-clasico]], [[meditacion]], [[michael-nielsen]], [[taxonomias-cognitivas-bloom]] — [[niklas-luhmann]] ya se había creado en el ingest paralelo de esta misma fecha
- Links corregidos: [[seleccion-grupal]] → [[darwinismo-clasico]], [[jon-kabat-zinn]] → [[meditacion]], [[andy-matuschak]] y [[quantum-country]] → [[michael-nielsen]], [[enlaces-entre-notas]] → [[niklas-luhmann]] (typo), [[habilidades-cognitivas]] → [[taxonomias-cognitivas-bloom]] (ya no "pendiente")
- `_wikilinks-deseados.md` actualizado: entrada de `taxonomias-cognitivas-bloom` resuelta
- Páginas actualizadas: [[index]] (5 entradas nuevas repartidas en "Gestión del Conocimiento", "Matemáticas y Ciencia", "Mente y Conciencia", "Cognición y Psicología" y "Aprendizaje y Expertise"; duplicado de [[niklas-luhmann]] eliminado; conteo corregido a 77)
- Verificación: `./scripts/lint.sh` sin issues salvo el conteo, ya corregido
- Contradicciones detectadas: ninguna

## [2026-07-13] ingest | Learning How to Read (Niklas Luhmann)

- Fuente guardada: `sources/learning-how-to-read.md` — https://luhmann.surge.sh/learning-how-to-read
- Páginas creadas: [[tipos-de-texto-luhmann]], [[lectura-de-textos-teoricos]]
- Páginas actualizadas: [[index]] (2 entradas en "Gestión del Conocimiento"), [[niklas-luhmann]] (nueva fuente y conexión), [[zettelkasten]] (enlace nuevo a Luhmann como autor del método de lectura), [[tecnica-feynman]] (enlace nuevo por paralelismo de reformulación)
- Concepto central: Luhmann distingue lectura poética, narrativa y teórica; para el texto teórico, el reto es identificar las pocas palabras conceptualmente decisivas y tomar notas como reformulación propia, no como extracto literal — la misma lógica que alimentó su propio zettelkasten
- Contradicciones detectadas: ninguna

## [2026-07-15] ingest | "¿Es tan importante el prompting?" — datos.gob.es

- Fuente guardada: `sources/prompting-alfabetizacion-ia.md` — https://datos.gob.es/es/blog/es-tan-importante-el-prompting-otras-claves-y-dimensiones-de-la-alfabetizacion-en-ia
- Páginas creadas: [[prompting]], [[alfabetizacion-ia]], [[sesgos-ia]], [[pensamiento-critico]], [[reglamento-ia-ue]]
- Páginas actualizadas: [[razonamiento]] (link a pensamiento-critico), [[index]] (5 entradas nuevas en "Inteligencia Artificial" y "Cognición y Psicología"; total 82 páginas)
- Concepto central: el prompting es solo una de 4 dimensiones de la alfabetización en IA; su protagonismo en la formación se debe a que es fácil de enseñar, no a que sea el factor más determinante; la base real es el conocimiento previo (del mundo, técnico, cultural y pensamiento crítico)
- Contradicciones detectadas: ninguna — `[[pensamiento-critico]]` complementa `[[razonamiento]]` sin solapar

## [2026-07-19] ingest | Computational Theory of Mind — Stanford Encyclopedia of Philosophy

- Fuente guardada: `sources/computational-theory-of-mind-sep.md` — https://plato.stanford.edu/entries/computational-mind/ (síntesis propia, no reproducción literal del original protegido por copyright)
- Páginas creadas: [[teoria-computacional-de-la-mente]], [[maquina-de-turing]], [[teoria-representacional-de-la-mente]], [[conexionismo]], [[habitacion-china]], [[cognicion-encarnada]], [[realizacion-multiple]]
- Páginas actualizadas: [[index]] (7 entradas nuevas en "Mente y Conciencia", conteo 82→89)
- Concepto central: la CTM sostiene que la mente computa al estilo de una máquina de Turing; sus dos grandes objeciones son la Habitación China (sintaxis sin semántica) y la cognición encarnada (el cuerpo y el entorno importan, no solo el cómputo interno); el conexionismo es su rival histórico dentro del propio programa computacionalista
- Contradicciones detectadas: ninguna — es territorio nuevo en la wiki (filosofía de la mente), sin páginas previas sobre el tema

## [2026-07-19] ingest | "Leveraging Compute, Etc." — Riva-Melissa Tez (Data Council / AI Council, vídeo YouTube)

- Fuente guardada: `sources/leveraging-compute-riva-tez.md` — https://www.youtube.com/watch?v=p9KuBE0ez2M (síntesis propia a partir de la transcripción automática; no reproduce el texto literal)
- Páginas creadas: [[riva-melissa-tez]], [[ley-de-moore]], [[litografia-euv]], [[curvas-s-progreso-tecnologico]], [[la-leccion-amarga]], [[paradoja-de-jevons]], [[benchmarking-de-ia]]
- Páginas actualizadas: [[index]] (3 entradas en "Inteligencia Artificial" + nueva categoría "Hardware y Cómputo" con 4 entradas, conteo 89→96)
- Concepto central: el cómputo (no los algoritmos) explica la mayoría de los saltos de progreso en IA (la lección amarga de Sutton); la Ley de Moore funcionó como profecía autocumplida sostenida por la creencia colectiva; el progreso tecnológico parece estancarse a nivel micro pero es exponencial a nivel macro (curvas S sucesivas); y muchos hitos mediáticos de IA confunden desempeño narrow con generalidad real
- Contradicciones detectadas: ninguna — territorio nuevo en la wiki (hardware/cómputo como motor de la IA), sin páginas previas sobre el tema

## [2026-07-20] nota personal | Abandono del proyecto

20 julio 2026 - abandono este proyecto porque no le veo el interés como herramienta de aprendizaje o repositorio de conocimiento. Las notas generadas no me aportan casi nada nuevo y todo me suena bastante artificial. Si no me he leído el artículo previamente no me entero de mucho y si lo he leídos las conclusiones que el sistema aporta no coinciden con lo que a mi me ha llamado la atención. No se si serviría para procesar información de una empresa como estoy haciendo en Agentus, pero como gestor de conocimiento personal no me convence
