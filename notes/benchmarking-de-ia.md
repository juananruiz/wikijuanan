---
title: "Crítica al Benchmarking de IA"
tags: [ia, filosofia]
created: 2026-07-19
source: sources/leveraging-compute-riva-tez.md
---

# Crítica al Benchmarking de IA

Argumento, desarrollado por Riva-Melissa Tez apoyándose en varias fuentes, de que muchos hitos mediáticos de IA demuestran desempeño impresionante en una tarea muy concreta, pero no generalidad real — y que esta confusión entre desempeño restringido y generalidad tiene una larga historia de crítica.

## Aspectos clave

- Hubert Dreyfus, ya en 1965 ("Alchemy and Artificial Intelligence"), señalaba los problemas de usar benchmarks estrechos para medir progreso general en IA
- Ejemplo citado: OpenAI Five, entrenado con miles de años de partidas de Dota 2 pero limitado a un subconjunto de personajes del juego, fue rápidamente derrotado por jugadores humanos una vez se hizo público — evidencia de que el desempeño no generalizaba tan bien como sugerían los titulares
- El paper "On the Measure of Intelligence" de François Chollet se destaca como una de las críticas más completas y rigurosas al benchmarking de IA: redefine la inteligencia en términos de capacidad de generalización, usa teoría algorítmica de la información para cuantificar la dificultad de generalizar, y propone un dataset (ARC) diseñado para medir esa capacidad en vez de memorización o habilidad estrecha
- La prensa tecnológica tiende a amplificar estos hitos como si demostraran inteligencia general, cuando en realidad demuestran cómputo y datos aplicados a una tarea muy específica — conecta con el argumento de [[la-leccion-amarga]] de que el cómputo y los datos, no los algoritmos, explican estos resultados, pero también permiten "esconderse" detrás de ellos

## Conexiones

- Desarrollada por [[riva-melissa-tez]] en su charla sobre cómputo e IA
- Contrasta con [[la-leccion-amarga]]: el mismo cómputo que produce avances reales también permite demostraciones de IA que parecen más generales de lo que son

## Fuentes

- `sources/leveraging-compute-riva-tez.md` — 2026-07-19 — charla "Leveraging Compute, Etc." de Riva-Melissa Tez (Data Council / AI Council), citando a Hubert Dreyfus (1965) y François Chollet, "On the Measure of Intelligence"
