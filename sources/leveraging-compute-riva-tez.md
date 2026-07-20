---
tags:
  - "video"
authors: "Riva-Melissa Tez"
source: "https://www.youtube.com/watch?v=p9KuBE0ez2M"
description: "Síntesis propia (no transcripción literal) de la charla 'Leveraging Compute, Etc.' de Riva-Melissa Tez en Data Council / AI Council."
retrieved: 2026-07-19
---

# Leveraging Compute, Etc. — Riva-Melissa Tez (Data Council / AI Council, Intel)

*Nota: este documento es una síntesis y paráfrasis propia de la charla, no una transcripción literal. Duración original ~26 min.*

Riva-Melissa Tez, directora sénior de iniciativas de estrategia tecnológica en Intel (antes cofundadora de un fondo de venture capital enfocado en IA en San Francisco), da una charla sobre cómo el cómputo — más que los algoritmos — ha sido el motor real de los avances en IA, y sobre el optimismo tecnológico frente al pesimismo habitual sobre los límites del progreso.

## Ideas principales

**La Ley de Moore como profecía autocumplida.** Gordon Moore, en 1965, no hizo tanto una predicción como estableció un objetivo de referencia (benchmark) que la industria decidió creer y perseguir. Tez sostiene que fue precisamente la creencia colectiva en que la ley se cumpliría lo que permitió que se cumpliera durante más de 50 años — la industria diseñaba hacia ese objetivo. Cita ejemplos históricos de "pesimismo tecnológico" recurrente (desde 1899 hasta hoy) que subestimó sistemáticamente el progreso futuro.

**El progreso es contraintuitivo: micro vs. macro.** Cuando se está "dentro" de una curva tecnológica concreta (una curva S), el progreso puede parecer que se estanca — como ocurrió con la litografía en torno a 2005, atascada en 193 nm durante años, hasta que la litografía ultravioleta extrema (EUV) permitió saltar a procesos de 13.5 nm. Vista desde dentro de la curva antigua, no se podía anticipar la nueva curva S que vendría a continuación. Tez usa esto (y la "Ley de Bell" de nuevas clases de computación cada ~10 años) para argumentar que el estancamiento aparente a nivel micro no implica estancamiento del progreso a nivel macro.

**Compute y datasets como los héroes olvidados de la IA.** Citando el ensayo "The Bitter Lesson" de Richard Sutton, Tez argumenta que los grandes saltos de la IA (Atari con el Arcade Learning Environment en 2013, AlphaGo, etc.) se explican menos por ajustes algorítmicos ingeniosos y más por el acceso a datasets/entornos y a mucho más cómputo — cita un incremento de ~300.000x en la demanda de cómputo entre AlexNet y AlphaGo Zero.

**La paradoja de Jevons aplicada al cómputo.** Igual que ocurre con el consumo de combustible (cuanto más eficiente y barato se vuelve, más se consume en total), Tez argumenta que a medida que el cómputo se abarata y acelera, la demanda seguirá superando siempre a la innovación que lo abarata.

**Relación simbiótica hardware-software.** Pone el ejemplo de equipos de diseño de chips en Intel que usan aprendizaje por refuerzo para acelerar la depuración y validación de nuevos chips — el hardware permite el progreso en IA, y esa misma IA se usa después para acelerar el diseño del siguiente hardware.

**¿Complejidad = declive del software?** Responde a la charla de Jonathan Blow "Preventing the Collapse of Civilization", que sostiene que el software se ha vuelto tan complejo y dependiente de capas heredadas que está en declive silencioso. Tez matiza: quizá el software sí es cada vez más complejo, pero eso no significa que haya que "volver a los primeros principios" con un único lenguaje/instrucción universal (lo compara, en broma, con un ideal centralista de "un computador para todos"). Pone la industria aeroespacial como contraejemplo de sistema complejo que sí mantiene altísima calidad (cero muertes en aviones comerciales en 2017) porque los incentivos y el liderazgo lo exigen — sugiere que el problema del software no es la complejidad en sí, sino la falta de incentivos y liderazgo para "ensuciarse las manos" arreglándolo.

**Los benchmarks de IA sobrestiman la generalidad.** Cita el artículo de 1965 de Hubert Dreyfus ("Alchemy and Artificial Intelligence") como ejemplo temprano de crítica al benchmarking estrecho en IA, y señala que muchos "hitos" mediáticos de IA (pone el ejemplo de OpenAI Five jugando a Dota 2, entrenado con miles de años de partidas pero limitado a un subconjunto de personajes, y rápidamente vencido por jugadores humanos tras hacerse público) demuestran una capacidad muy narrow, no generalidad real. Destaca especialmente el paper "On the Measure of Intelligence" de François Chollet como una de las mejores críticas recientes al benchmarking de IA, que redefine la inteligencia en términos de generalización y propone una forma de cuantificar la dificultad de generalizar (usando teoría algorítmica de la información), junto con un dataset (ARC) para medirla.

**Cierre.** Tez pide más optimismo tecnológico (sin caer en el hype), más atención al cómputo y los datos como motores reales del progreso en IA, y más generalistas capaces de conectar hardware y software — cita una frase de Claude Shannon (1965, recogida por Dreyfus) sobre diseñar computadoras que operen en términos de patrones y conceptos vagamente similares, en vez de solo operaciones secuenciales exactas.

## Anécdota personal (contexto, no argumento central)

Tez abre la charla contando que, trabajando antes en venture capital, cofundó como broma en una conferencia de IA (NeurIPS) una startup falsa llamada "Rocket AI", que llegó a atraer interés de fondos de inversión reales antes de ser desenmascarada — anécdota que usa para ilustrar lo fácil que es generar hype en IA sin sustancia real.
