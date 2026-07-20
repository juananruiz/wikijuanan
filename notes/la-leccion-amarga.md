---
title: "La Lección Amarga (The Bitter Lesson) — Rich Sutton"
tags: [ia, hardware]
created: 2026-07-19
source: sources/leveraging-compute-riva-tez.md
---

# La Lección Amarga (The Bitter Lesson) — Rich Sutton

Ensayo de Richard Sutton (pionero del aprendizaje por refuerzo) citado por Riva-Melissa Tez: los grandes avances en IA no vienen tanto de ajustes algorítmicos ingeniosos como del aprovechamiento de mucho más cómputo. Cuando aparece una forma nueva de escalar el cómputo disponible, esa es la que produce el salto, más que el refinamiento manual de modelos.

## Aspectos clave

- Tez ilustra la idea con la historia del aprendizaje por refuerzo: el salto de 2013-2014 (DeepMind jugando videojuegos Atari) no se debió solo al algoritmo, sino también al Arcade Learning Environment (2013) como dataset/entorno estandarizado, y a mucho más cómputo disponible
- Cuantifica el salto en demanda de cómputo entre AlexNet y AlphaGo Zero en un factor de aproximadamente 300.000x
- De aquí se sigue el argumento de que datasets/entornos y cómputo son los "héroes olvidados" del progreso en IA, más que las innovaciones algorítmicas puntuales
- Conecta con la [[paradoja-de-jevons]]: el propio Sutton observa que a medida que el cómputo se abarata, su demanda tiende a crecer más rápido que la eficiencia ganada

## Conexiones

- Citada por [[riva-melissa-tez]] como influencia central de su charla sobre cómputo e IA
- Se relaciona con la [[paradoja-de-jevons]] aplicada al cómputo
- Contrasta con el enfoque del [[benchmarking-de-ia]], que critica medir el progreso solo por el desempeño en tareas concretas sin atender a si ese desempeño generaliza

## Fuentes

- `sources/leveraging-compute-riva-tez.md` — 2026-07-19 — charla "Leveraging Compute, Etc." de Riva-Melissa Tez (Data Council / AI Council), citando el ensayo "The Bitter Lesson" de Richard Sutton
