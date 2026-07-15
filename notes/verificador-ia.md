---
title: "Verificador — Capa 2 del método Karpathy"
tags: [ia, llm, metodologia, claude, calidad, evaluacion]
created: 2026-07-09
source: https://www.youtube.com/watch?v=V_VN213mfwc
---

# Verificador — Capa 2 del método Karpathy

Segunda capa del [[metodo-karpathy-ia]]. El proceso de evaluación que va por encima de la [[spec-ia]]. Lo más frustrante de trabajar con IA no es generar el contenido sino validar si está bien generado — el verificador resuelve esto.

## La metáfora: animales vs fantasmas

La IA no tiene objetivos, ambiciones ni motivaciones propias (como tendrían las personas). Es más útil imaginarla como un bibliotecario robot: puede responder basándose en todos los libros de su biblioteca, pero si le falta un libro (información sobre ti, tu negocio, tus objetivos), no lo tendrá. Y lo peor: **la IA tiende a satisfacer**, es decir, se inventa información y la presenta con total confianza.

## Los 3 mecanismos del verificador

### 1. Definir criterios de calidad antes de empezar

No basta con decirle a la IA "hazlo bien". Hay que definir explícitamente:

- ¿Qué es una respuesta de calidad para este caso?
- ¿Qué partes debe tener el output para considerarse correcto?
- ¿Cuáles son los criterios concretos de éxito?

Cuanto más concreto seas, menos se desviará la IA.

### 2. Usar un segundo modelo como crítico

Imagina tener un segundo bibliotecario con acceso a una biblioteca diferente. Este segundo modelo tiene los criterios de calidad y puede decir si el output del primero los cumple o no. En la práctica: pasar el output de un agente a otro modelo para que lo evalúe contra los criterios definidos.

### 3. Incorporar señales externas

Conectar la IA con fuentes reales de información en lugar de dejarla generar desde su memoria interna:

- Si conoces las fuentes relevantes, pásalas explícitamente
- Si estás creando un informe, usa informes anteriores como referencia de estructura
- Deja que el propio agente valide el funcionamiento de lo que construye (self-verification)

## Bucles de feedback

Según Boris Cherny (co-creador de Claude Code), un buen bucle de feedback puede dar 2-3 veces mejores outputs. Un agente que revisa en bucle su propio trabajo detecta más errores, acumula más contexto y converge hacia un resultado de mayor calidad. Coste: más tokens. Beneficio: resultado prácticamente perfecto.

## Conexiones

- Es parte de [[metodo-karpathy-ia]]
- El verificador evalúa outputs producidos bajo la [[spec-ia]]
- Vive dentro del [[entorno-ia]]
- La idea de criterios explícitos conecta con [[practica-deliberada]] (Ericsson): el feedback de calidad es prerequisito del aprendizaje experto

## Fuentes

- [Vídeo: Álvaro Morales sobre el método Karpathy](https://www.youtube.com/watch?v=V_VN213mfwc) — 2026-07-09
