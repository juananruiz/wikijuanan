---
title: "Serie de Fibonacci"
tags: [matematicas, fibonacci, naturaleza, patrones]
created: 2026-06-28
source: nota-personal
---

# Serie de Fibonacci

Sucesión de números donde cada término es la suma de los dos anteriores. Aparece de forma inesperada en la naturaleza, el arte y las matemáticas, y está íntimamente ligada a la [[proporcion-aurea]].

## La sucesión

Definición formal:

```
F(0) = 0
F(1) = 1
F(n) = F(n−1) + F(n−2)
```

Los primeros términos:

| n | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| F(n) | 0 | 1 | 1 | 2 | 3 | 5 | 8 | 13 | 21 | 34 | 55 |

## La conexión con la proporción áurea

Si dividimos cada término por el anterior, la razón se acerca progresivamente a φ (phi):

| F(n+1) / F(n) | Valor |
|---|---|
| 2 / 1 | 2.000 |
| 3 / 2 | 1.500 |
| 5 / 3 | 1.667 |
| 8 / 5 | 1.600 |
| 13 / 8 | 1.625 |
| 21 / 13 | 1.615 |
| 34 / 21 | 1.619 |
| 55 / 34 | 1.618 |
| … | → **φ ≈ 1.6180339…** |

**A medida que n crece, la razón F(n+1)/F(n) converge exactamente a φ.** Esto no es una coincidencia: la [[proporcion-aurea]] es la solución a la ecuación φ² = φ + 1, la misma relación de recurrencia que define Fibonacci.

## En la naturaleza

La serie aparece porque los procesos naturales de crecimiento tienden a repetir estructuras con la relación de recurrencia anterior:

- **Filotaxis**: el número de espirales en una piña, un girasol o una alcachofa son casi siempre dos números consecutivos de Fibonacci (8 y 13, 21 y 34…). Esta disposición maximiza el espacio entre semillas.
- **Conejos de Fibonacci**: el problema original de Leonardo de Pisa (1202) que dio nombre a la serie: cuántas parejas de conejos hay cada mes si cada pareja adulta produce una nueva pareja mensual.
- **Ramas de árboles**: el número de ramas en cada nivel sigue la secuencia.
- **Espirales de Nautilus**: la concha sigue una espiral logarítmica cuya razón de crecimiento es φ.

## Fórmula cerrada (Binet)

No es necesario calcular todos los términos anteriores para obtener el n-ésimo. La fórmula de Binet da el resultado directamente:

```
F(n) = (φⁿ − ψⁿ) / √5

donde φ = (1 + √5) / 2  ≈ 1.618…
      ψ = (1 − √5) / 2  ≈ −0.618…
```

Curioso: aunque φ y ψ son irracionales, la fórmula siempre produce un entero.

## Historia

- **Leonardo de Pisa** ("Fibonacci"), 1202 — introduce la sucesión en Europa en *Liber Abaci* para modelar el crecimiento de una población de conejos.
- La secuencia era ya conocida en matemáticas indias (Virahanka, Gopāla, Hemachandra, siglos VI-XII) para contar combinaciones de sílabas largas y cortas.
- El nombre "Fibonacci" se popularizó en el siglo XIX gracias al matemático Guillaume Libri.

## Conexiones

- Directamente relacionado con [[proporcion-aurea]] — converge a φ
- Aparece en patrones de la naturaleza (filotaxis, espirales)

## Fuentes

- Leonardo de Pisa, *Liber Abaci* (1202)
- Livio, Mario. *The Golden Ratio* (2002)
