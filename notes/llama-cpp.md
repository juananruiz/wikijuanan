---
title: "llama.cpp"
tags: [ia, inferencia, hardware, rust, cpp, gpu]
created: 2026-06-28
source: sources/ollama.md
---

# llama.cpp

Biblioteca de código abierto escrita en C/C++ que realiza la inferencia de modelos de lenguaje directamente sobre el hardware del usuario. Es el motor que usa [[ollama]] bajo el capó — y muchas otras herramientas de IA local.

## Por qué existe

Los frameworks como PyTorch/TensorFlow son potentes pero pesados: dependen de Python, de grandes runtimes y de configuraciones complejas de CUDA. `llama.cpp` fue creado por Georgi Gerganov para demostrar que la inferencia de LLMs puede hacerse en C puro, sin dependencias externas, con rendimiento máximo.

## Qué hace exactamente

Toma un modelo en formato [[gguf]] y ejecuta la matemática de la red neuronal (multiplicación de matrices, atención, softmax…) de forma altamente optimizada:

- **SIMD:** Usa instrucciones vectoriales del procesador (AVX2, ARM NEON) para procesar múltiples valores en paralelo
- **CUDA / ROCm:** Offload de kernels a GPU NVIDIA o AMD respectivamente
- **Metal:** Soporte nativo para Apple Silicon (M1/M2/M3)
- **Fallback CPU:** Funciona sin GPU, más lento pero operativo

## KV Cache

Durante una conversación, el modelo debe "recordar" los tokens anteriores. Recalcular toda la atención desde cero en cada turno sería muy caro. El **KV Cache** (Key-Value Cache) guarda los estados intermedios calculados:

- Se almacena en VRAM para máxima velocidad
- Permite respuestas de conversación mucho más rápidas que el primer turno
- Se invalida cuando el contexto supera la ventana máxima del modelo

## Streaming

`llama.cpp` genera tokens uno por uno y los emite en tiempo real. [[ollama]] recoge este stream y lo reenvía al cliente. Por eso el texto aparece letra a letra en lugar de esperar toda la respuesta.

## Cuantización

`llama.cpp` es quien implementa y aprovecha la cuantización de [[gguf]]. Un modelo Q4_K_M, por ejemplo, usa ~4 bits por parámetro en lugar de 16, reduciendo la memoria a ~25% con pérdida mínima de calidad.

## Conexiones

- Usado por [[ollama]] como motor de inferencia
- Lee modelos en formato [[gguf]]
- Relacionado con [[local-first]] (inferencia sin conexión a internet)

## Fuentes

- `sources/ollama.md` — 2026-06-28
- [github.com/ggerganov/llama.cpp](https://github.com/ggerganov/llama.cpp) — repositorio oficial de Georgi Gerganov
