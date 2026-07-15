---
title: "Ollama"
tags: [ia, herramientas, modelos-locales, inferencia, cli]
created: 2026-06-28
source: sources/ollama.md
---

# Ollama

Herramienta que permite ejecutar modelos de lenguaje grandes (LLMs) en local con un solo comando. Actúa como orquestador entre el usuario y el motor de inferencia: descarga modelos, gestiona memoria y expone una API REST local.

## Qué es (y qué no es)

Ollama **no es el modelo de IA**. Es el programa que permite cargar, descargar y ejecutar modelos. Un binario escrito en Go que:

- Abre un servidor HTTP/JSON local en `http://127.0.0.1:11434`
- Almacena modelos descargados en `~/.ollama/models`
- Decide qué modelo cargar en VRAM y cuándo liberarlo
- Delega los cálculos a [[llama-cpp]]

## Arquitectura de tres capas

```
Cliente (CLI / SDK / API)
        ↓
Ollama Daemon  (ollama serve)
        ↓
llama.cpp      → VRAM GPU → CPU RAM (fallback)
```

1. El **cliente** envía `ollama run mistral`
2. El **daemon** verifica si el modelo existe local; si no, lo descarga en formato [[gguf]]
3. **[[llama-cpp]]** ejecuta la inferencia usando GPU (CUDA/ROCm) o CPU

## Flujo de una inferencia

1. Ollama descarga el `.gguf` si no está en caché local
2. Reserva espacio en VRAM (o RAM si no hay GPU)
3. `llama.cpp` descomprime el modelo cuantizado en memoria
4. Procesa el prompt token por token
5. Guarda el **KV Cache** para no recalcular en turnos de conversación
6. Devuelve los tokens en **streaming** a medida que se generan

## Modelfiles

Análogo a los Dockerfile de Docker. Permiten:

- Fijar un **system prompt** por defecto para el modelo
- Fusionar adaptadores **LoRA** temporalmente durante la inferencia
- Crear "sabores" de un modelo base sin reemplazarlo

```bash
FROM llama3
SYSTEM "Eres un asistente experto en Python. Responde siempre en español."
```

## Comandos clave

| Comando | Acción |
|---|---|
| `ollama serve` | Arranca el daemon (suele iniciarse automáticamente) |
| `ollama run <modelo>` | Descarga (si es necesario) y ejecuta el modelo |
| `ollama pull <modelo>` | Solo descarga, sin iniciar chat |
| `ollama list` | Lista los modelos instalados |
| `ollama rm <modelo>` | Elimina el modelo y libera VRAM/disco |
| `ollama ps` | Muestra modelos activos en memoria |

## Por qué es relevante para desarrolladores

La API REST en `:11434` es compatible con la API de OpenAI, lo que permite apuntar muchas bibliotecas y herramientas existentes a Ollama sin cambiar código:

```bash
curl http://localhost:11434/api/generate \
  -d '{"model": "mistral", "prompt": "¿Qué es un transformer?"}'
```

## Conexiones

- Usa [[llama-cpp]] como motor de inferencia
- Usa [[gguf]] como formato de modelo
- Se complementa con [[qmd]] para búsqueda semántica local
- Se relaciona con [[local-first]] (todo en el dispositivo del usuario)
- Contrasta con APIs de cloud como OpenAI/Anthropic

## Fuentes

- `sources/ollama.md` — 2026-06-28 — explicación técnica aportada por el usuario
- [ollama.com](https://ollama.com) — sitio oficial
- [github.com/ollama/ollama](https://github.com/ollama/ollama) — repositorio oficial
