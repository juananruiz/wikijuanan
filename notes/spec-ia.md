---
title: "Spec — Capa 1 del método Karpathy"
tags: [ia, llm, metodologia, claude, prompt-engineering]
created: 2026-07-09
source: https://www.youtube.com/watch?v=V_VN213mfwc
---

# Spec — Capa 1 del método Karpathy

Primera capa del [[metodo-karpathy-ia]]. La spec es la forma en que entregas contexto al LLM para que sepa exactamente cómo quieres trabajar. Similar al "plan mode" de los agentes de IA, pero va más allá: se construye codo a codo con la IA para generar una especificación muy detallada del objetivo.

## Los 3 pasos para construir una buena spec

### Paso 1: Descubrir el objetivo real

Hay diferencia entre una tarea y un objetivo:

- **Tarea**: "Créame un informe"
- **Objetivo real**: ¿Para qué sirve ese informe? ¿Quién lo leerá? ¿Qué decisión debe facilitar?

El objetivo real es lo que tienes que trasladar a la IA. Para descubrirlo, pide al LLM que te entreviste: "Entrevístame para identificar el objetivo real de esta tarea." Así sacas a la superficie el razonamiento que ya tienes en la cabeza pero que te cuesta expresar.

### Paso 2: Trabajar de forma ágil

La mayoría trabaja con IA en modo cascada: pasan una tarea enorme y esperan el resultado perfecto. El problema: con tareas muy grandes la IA tiende a desviarse.

La alternativa: **desmigar las tareas grandes en bloques pequeños**. Ejecuta un bloque, revísalo, valídalo y pasa al siguiente. Esto garantiza un resultado final mucho mejor.

### Paso 3: Ser extremadamente preciso

Cuanto más preciso seas, menos tendrá que asumir la IA. Cada suposición que hace la IA es una oportunidad de equivocarse. Pídele que obligue a validar explícitamente las decisiones importantes antes de ejecutarlas.

## Aspectos clave

- El objetivo real nunca lo decide la IA — lo decides tú
- La spec no es un prompt; es una especificación construida en conversación
- La precisión reduce la superficie de error de forma multiplicativa

## Conexiones

- Es parte de [[metodo-karpathy-ia]]
- La spec define el contexto; el [[verificador-ia]] evalúa el output contra ese contexto
- Complementa la idea de contexto en [[llm-wiki-pattern]]: la wiki es, en parte, una spec persistente
- Relacionado con [[practica-deliberada]]: definir bien el objetivo es el primer paso del aprendizaje experto

## Fuentes

- [Vídeo: Álvaro Morales sobre el método Karpathy](https://www.youtube.com/watch?v=V_VN213mfwc) — 2026-07-09
