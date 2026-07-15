# Ollama — Cómo funciona por dentro

Fuente: aportado por el usuario 2026-06-27

---

Ollama es una herramienta fascinante porque actúa como una capa de abstracción que te permite ejecutar modelos de lenguaje locales de forma sencilla, ocultando la complejidad subyacente.

Para entender **Ollama "por dentro"**, hay que desglosarlo en tres componentes principales: **El Orquestador (Ollama), el Motor de Inferencia (llama.cpp) y el Formato del Modelo (GGUF)**.

## 1. La Arquitectura General

Imagina que Ollama es un "traductor" entre la terminal de tu computadora y el hardware (GPU/CPU).

1. **Cliente (CLI/SDK):** Tú escribes `ollama run llama2`.
2. **Servidor (Ollama Daemon):** Un proceso en segundo plano (`ollama serve`) escucha las peticiones y gestiona el estado de los modelos.
3. **Motor (llama.cpp):** La librería real que realiza los cálculos matemáticos (inferencia) utilizando el procesador gráfico (GPU) o la CPU.

## 2. El Corazón: ¿Qué es Ollama en realidad?

Es vital entender esto: **Ollama no es el modelo de IA**. Ollama es el **programa que permite cargar, descargar y ejecutar modelos de IA**.

Bajo el capó, Ollama es un binario escrito en **Go** (Golang) que expone una API RESTful.

* **API Local:** Ollama abre un servidor HTTP/JSON local (normalmente en `http://127.0.0.1:11434`).
* **Gestión de Memoria:** Ollama decide qué modelo cargar en la memoria RAM/VRAM de la GPU y cuándo liberarlo.
* **Caché de Datos:** Almacena los modelos descargados en tu directorio (por defecto `~/.ollama/models`) para que no se descarguen cada vez que haces una pregunta.

## 3. El Motor de Inferencia: `llama.cpp`

Esta es la joya oculta. Ollama no "piensa" por sí mismo, delega toda la carga matemática a una biblioteca llamada **`llama.cpp`**.

* **¿Qué hace?** `llama.cpp` es una biblioteca de código abierto escrita en C/C++ optimizada para inferencia.
* **Soporte de Hardware:** Está altamente optimizada para usar **VRAM** de GPUs NVIDIA (con CUDA) o AMD (con ROCm), y también puede usar la CPU si no tienes GPU o si la carga es muy pequeña.
* **Quantización (Cuantización):** Los modelos originales suelen ser de precisión flotante (16-bit), lo que requiere mucha memoria. `llama.cpp` utiliza formatos **GGUF** que comprimen los pesos del modelo (Q4_K_M, Q5_K_M, etc.). Esto permite que modelos masivos (como Llama 3 70B) funcionen en una laptop con 16GB de RAM, sacrificando un poco de precisión para ganar rendimiento y velocidad.

## 4. Flujo de Datos Paso a Paso

Cuando ejecutas un comando como `ollama run mistral`, ocurre lo siguiente en milisegundos:

1. **Validación:** Ollama verifica si el modelo "mistral" existe en la carpeta de modelos locales. Si no, descarga el archivo `.gguf` de su registro.
2. **Asignación de Memoria:** Ollama solicita al sistema operativo que reserve espacio en la VRAM.
3. **Descompresión:** Si el modelo viene comprimido (cuantizado), `llama.cpp` lo descomprime en memoria para lectura.
4. **Inferencia (Prompt):** Envías una pregunta (el prompt). `llama.cpp` procesa el texto token por token.
5. **Generación (KV Cache):** Durante la generación de texto, Ollama guarda el estado "activado" de la memoria intermedia (el KV Cache) en GPU para no recalcular cada paso. Esto acelera respuestas de conversación.
6. **Streaming:** Ollama no espera a generar todo el texto. Lo envía en tiempo real a tu terminal a medida que se calcula (streaming).

## 5. Gestión de Modelos y Modelfiles

Ollama también maneja **Modelfiles**. Esto permite personalizar la carga del modelo.

* **Adaptadores (LoRA):** Puedes cargar "pesos adicionales" (adapters) en el modelo sin reemplazarlo, usando Ollama para fusionar estos pesos temporalmente durante la inferencia.
* **System Prompt:** Puedes definir una configuración de sistema por defecto que se pasa antes de que el usuario hable.

## 6. ¿Por qué Ollama usa GGUF y no el formato original?

El formato nativo de la mayoría de los modelos Llama es **safetensors** o binario propio de Transformers. Sin embargo, esto no es portátil entre diferentes tarjetas gráficas.

Ollama usa **GGUF** porque:
1. **Es portable:** Un modelo GGUF puede correr en Windows, Linux y Mac.
2. **Gestión de memoria inteligente:** `llama.cpp` decide automáticamente dónde meter los pesos: en la GPU primero, y si sobra memoria RAM, descarga a la CPU para aprovecharla.

## 7. ¿Cómo se gestiona la GPU?

Ollama detecta automáticamente tus dispositivos (`/dev/dri/card0` en Linux, `nvidia-smi` en Windows).

* **Contexto de GPU:** Si tienes una GPU potente (ej. RTX 4090), Ollama puede cargar modelos de hasta 70B en cuantización 4-bit.
* **Fallback a CPU:** Si la GPU se satura, Ollama intenta gestionar la carga hacia la RAM, aunque esto es mucho más lento.
* **Múltiples modelos:** Ollama mantiene una memoria de qué modelos están activos. Si terminas un modelo con `ollama rm`, libera la VRAM inmediatamente.

## Resumen visual del flujo

```
[ Tu Terminal ]
     |
     v
[ Cliente Ollama ] (oculto en ~/.ollama)
     |
     v
[ API Server Ollama ] (ollama serve)
     |
     +---> [ Sistema de Archivos ] (Modelos .gguf)
     |
     v
[ llama.cpp (Librería Inferencia) ]
     |
     +---> [ VRAM GPU ] (Cuadrícula de atención / Kernels CUDA/ROCm)
     |
     +---> [ CPU RAM ] (Fallback)
```
