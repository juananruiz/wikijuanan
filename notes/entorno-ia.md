---
title: "Entorno — Capa 3 del método Karpathy"
tags: [ia, llm, metodologia, claude, claude-md, skills]
created: 2026-07-09
source: https://www.youtube.com/watch?v=V_VN213mfwc
---

# Entorno — Capa 3 del método Karpathy

Tercera capa del [[metodo-karpathy-ia]]. El "taller" donde viven la [[spec-ia]] y el [[verificador-ia]]. El error más común: empezar desde cero cada vez que se usa la IA, sin un sistema que mejore con el tiempo.

## Los 4 pilares del entorno

### 1. Configurar el Claude.md

El primer archivo que lee Claude Code al iniciar un proyecto. Define:

- De quién es el agente (rol, identidad)
- El contexto base que debe leer siempre al inicio
- Qué documentos cargar bajo demanda (no todo al inicio)
- Cómo organizar la carga de contexto para no saturar el contexto inicial

### 2. Base de conocimiento sólida

Documentación sobre quién eres, tu negocio, tus procesos, tu visión. Permite que la IA se alinee totalmente contigo sin tener que re-explicar el contexto en cada sesión. Ejemplos:

- Perfiles de clientes
- Estructura de proyectos en curso
- Preferencias y estilos de trabajo
- Objetivos y estrategia

### 3. Skills (procesos reutilizables)

Una skill es cualquier proceso que haces de forma repetitiva. Convertirlo en skill evita re-explicar el proceso en cada sesión. Ejemplos:

- "Crear el calendario de contenido de LinkedIn de esta semana"
- "Hacer la retrospectiva semanal del proyecto X"
- "Redactar el informe de estado del cliente Y"

La IA sabe exactamente cómo hacerlo: estructura, tono, contexto previo. Ahorra hasta 30-60 minutos por tarea recurrente.

### 4. Reglas explícitas de comportamiento

Una regla en un prompt es solo una sugerencia que la IA puede ignorar. Una restricción técnica en el sistema es una norma real. Tres grupos:

- **Siempre hacer**: acciones que la IA debe ejecutar sin pedir permiso
- **Preguntar antes de ejecutar**: decisiones importantes que requieren validación humana
- **Nunca hacer**: límites que la IA no debe cruzar bajo ninguna circunstancia

Es tan importante decirle lo que *no* debe hacer como lo que sí debe hacer.

## Por qué el entorno es crítico

Sin entorno, cada sesión empieza desde cero: volver a explicar quién eres, cómo quieres trabajar, qué proyectos tienes. Con entorno, la IA arranca con todo el contexto cargado y el sistema mejora con el tiempo.

## Conexiones

- Es parte de [[metodo-karpathy-ia]]
- Contiene la [[spec-ia]] y el [[verificador-ia]]
- El Claude.md es la "Capa 3" del [[llm-wiki-pattern]] (el esquema de configuración del LLM)
- Las skills son análogas a las [[operaciones-wiki-llm]]: procesos bien definidos que el LLM ejecuta de forma reproducible

## Fuentes

- [Vídeo: Álvaro Morales sobre el método Karpathy](https://www.youtube.com/watch?v=V_VN213mfwc) — 2026-07-09
