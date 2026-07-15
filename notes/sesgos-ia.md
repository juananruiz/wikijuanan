---
title: "Sesgos en IA"
tags: [ia, sesgos, etica-ia, cultura, representacion]
created: 2026-07-15
source: sources/prompting-alfabetizacion-ia.md
---

# Sesgos en IA

Distorsiones sistemáticas en los sistemas de IA derivadas de los datos con que fueron entrenados, de quién los configuró y desde qué contexto cultural. Conocerlos forma parte de la [[alfabetizacion-ia]].

## Tipos principales

### Sesgos lingüísticos
El predominio del inglés en los datos de entrenamiento hace que los modelos respondan de forma más rica y precisa en inglés que en otras lenguas. También reflejan la cultura occidental anglosajona como norma implícita.

### Sesgos geográficos y culturales
Las respuestas tienden a centrarse en Europa occidental y EE. UU. como referencia por defecto, invisibilizando otros contextos. Un prompt sin contexto geográfico explícito recibirá automáticamente una respuesta occidentalizada.

### Sesgos de representación (raza y género)
Los modelos reproducen y pueden amplificar sesgos de raza, género y otros ejes de desigualdad presentes en los datos de entrenamiento. Requieren control activo desde el uso.

### Sesgos geopolíticos y empresariales
Los modelos reflejan los intereses y prioridades de las empresas que los desarrollan, su país de origen y el contexto regulatorio en que operan.

## Aspectos clave

- Los sesgos no se eliminan con un buen [[prompting]], pero se pueden mitigar especificando explícitamente contexto, idioma, geografía y punto de vista
- Detectar el *AI slop* (contenido mediocre o sesgado) requiere conocimiento del mundo y [[pensamiento-critico]]
- La regulación (ver [[reglamento-ia-ue]]) no aborda directamente los sesgos, pero el marco de [[alfabetizacion-ia]] sí los incluye como conocimiento necesario

## Conexiones

- Forma parte de la dimensión 3 de [[alfabetizacion-ia]] — contexto social y cultural
- Mitigables mediante pautas de [[prompting]] — contexto explícito en cada petición
- Requieren [[pensamiento-critico]] para detectarse en las respuestas
- Relacionado con [[habilidades-cognitivas]] — detectar sesgos activa razonamiento crítico

## Fuentes

- `sources/prompting-alfabetizacion-ia.md` — 2026-07-08 — "¿Es tan importante el prompting?", datos.gob.es
