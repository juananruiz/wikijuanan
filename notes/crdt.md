---
title: "CRDT (Conflict-free Replicated Data Type)"
tags: [tecnologia, datos, sincronizacion]
created: 2026-06-27
source: semilla
---

# CRDT (Conflict-free Replicated Data Type)

Estructura de datos que permite a múltiples réplicas actualizarse de forma
independiente y converger automáticamente al mismo estado sin conflictos, sin
necesidad de un servidor central que coordine. Es la tecnología que hace viable la
sincronización en el modelo [[local-first]].

## Aspectos clave

- **Convergencia garantizada**: todas las réplicas llegan al mismo estado final
  independientemente del orden en que reciban las actualizaciones.
- **Sin coordinación central**: cada nodo aplica cambios localmente y los propaga.
- **Tipos comunes**: contadores, conjuntos (G-Set, OR-Set), registros y secuencias
  (usadas en edición colaborativa de texto).
- **Trade-off**: el merge automático tiene coste en metadatos y memoria.

## Conexiones

- Hace posible la sincronización sin conflictos del enfoque [[local-first]]
- Alternativa descentralizada al modelo [[cloud-first]] de servidor autoritativo

## Fuentes

- Página semilla — 2026-06-27 — creada para resolver enlace pendiente desde [[local-first]]
