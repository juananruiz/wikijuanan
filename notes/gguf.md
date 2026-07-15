---
title: "GGUF — Formato de Modelo para Inferencia Local"
tags: [ia, modelos-locales, formato, cuantizacion, llama-cpp]
created: 2026-06-28
source: sources/ollama.md
---

# GGUF

Formato de archivo para almacenar modelos de lenguaje diseñado para inferencia local con [[llama-cpp]]. Sustituye al formato GGML anterior. Su nombre viene de "GGML Unified Format".

## Por qué existe GGUF

Los modelos de HuggingFace suelen distribuirse en **safetensors** o PyTorch `.bin` — formatos pensados para entrenamiento, no para inferencia eficiente en hardware variado. GGUF fue diseñado específicamente para:

1. **Portabilidad:** Un mismo archivo `.gguf` funciona en Windows, Linux y macOS
2. **Cuantización integrada:** El formato codifica los pesos con menos bits
3. **Split GPU/CPU:** [[llama-cpp]] puede colocar parte del modelo en VRAM y el resto en RAM

## Cuantización: la clave del tamaño

Los modelos originales usan parámetros en **float16** (16 bits por valor). La cuantización comprime esto:

| Nivel | Bits por peso | Calidad | Memoria (modelo 7B) |
|---|---|---|---|
| Q2_K | ~2.5 bits | Baja | ~2.8 GB |
| Q4_K_M | ~4.8 bits | Buena | ~4.1 GB |
| Q5_K_M | ~5.7 bits | Muy buena | ~4.8 GB |
| Q8_0 | 8 bits | Casi perfecta | ~7.7 GB |
| F16 | 16 bits | Original | ~14 GB |

**Q4_K_M** es el equilibrio habitual: cabe en laptops con 8 GB de RAM con calidad aceptable.

## Cuándo elegir cada nivel

- Si tienes poca VRAM (4-8 GB): Q4_K_M
- Si quieres calidad máxima local: Q5_K_M o Q8_0
- Para desarrollo/testing rápido: Q2_K (más pequeño, peor calidad)

## GGUF vs safetensors

| | GGUF | safetensors |
|---|---|---|
| Objetivo | Inferencia local | Distribución / fine-tuning |
| Cuantización | Integrada | No (requiere conversión) |
| Hardware | Multi-plataforma | Depende del framework |
| Tamaño | Reducido (Q4≈25%) | Completo |

## Conexiones

- Leído por [[llama-cpp]] para inferencia
- Descargado y gestionado por [[ollama]]
- Relacionado con [[local-first]] — modelos en tu disco, sin API externa

## Fuentes

- `sources/ollama.md` — 2026-06-28
- [github.com/ggerganov/ggml](https://github.com/ggerganov/ggml) — especificación del formato
