---
title: "Método Karpathy para trabajar con IA"
tags: [ia, llm, metodologia, claude]
created: 2026-07-09
source: https://www.youtube.com/watch?v=V_VN213mfwc
---

# Método Karpathy para trabajar con IA

Marco de 3 capas para trabajar eficazmente con LLMs como Claude, desarrollado por Andrej Karpathy (ex director de IA de Tesla). El problema raíz que resuelve: la IA es brillante en lo que puede medir, pero falla cuando le falta contexto — y lo peor es que no sabe que está fallando.

## El problema: la brecha de contexto

Ejemplo de Karpathy: "Quiero ir a lavar el coche. El lavadero está a 50 m. ¿Debería ir andando o en coche?" La mayoría de modelos contestan que andando — correcto en abstracto, incorrecto si *tú* vas en coche. La IA resuelve lo que puede medir; la brecha entre lo que tú sabes y lo que la IA procesa es el problema que el método intenta cerrar.

## Las 3 capas

### Capa 1: [[spec-ia]] — La especificación

Cómo entregar contexto a la IA para que sepa exactamente cómo quieres trabajar. Incluye: descubrir el objetivo real (no solo la tarea), trabajar de forma ágil en bloques pequeños, y ser extremadamente preciso.

### Capa 2: [[verificador-ia]] — El verificador

El proceso de evaluación que va por encima de la spec. Define criterios de calidad antes de empezar, usa un segundo modelo como crítico y conecta la IA con fuentes reales de información. Los bucles de feedback pueden duplicar o triplicar la calidad del output.

### Capa 3: [[entorno-ia]] — El entorno

El "taller" donde viven la spec y el verificador. Incluye: configuración del Claude.md, base de conocimiento sólida, skills (procesos reutilizables) y reglas explícitas de comportamiento.

## La lección central

> "Puedes externalizar tu pensamiento, pero no puedes externalizar tu comprensión."
> — Andrej Karpathy

Las tres capas del método giran alrededor de esta idea: necesitas comprender tus objetivos, el contexto y qué son buenos resultados. La IA es la palanca; la comprensión sigue siendo humana.

## Conexiones

- Las 3 capas se detallan en [[spec-ia]], [[verificador-ia]], [[entorno-ia]]
- Relacionado con [[llm-wiki-pattern]] (Karpathy sobre gestión de conocimiento con LLMs, diferente aplicación)
- Complementa [[arquitectura-wiki-llm]] y [[operaciones-wiki-llm]]

## Fuentes

- [Vídeo: Usa Claude Code y consigue que te paguen +3000€/mes](https://www.youtube.com/watch?v=V_VN213mfwc) — Álvaro Morales (Automatizado) — 2026-07-09
