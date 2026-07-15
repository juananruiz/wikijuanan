---
title: "CLI — Interfaz de Línea de Comandos"
tags: [tecnologia, cli, terminal, unix, herramientas]
created: 2026-06-28
source: nota-personal
---

# CLI — Interfaz de Línea de Comandos

Una **CLI** (Command-Line Interface) es una forma de interactuar con un programa escribiendo texto en un terminal, en lugar de usar botones o menús gráficos. El usuario escribe un comando, pulsa Enter, y el programa responde con texto.

## Por qué importa

La CLI es el modo de operación natural de Unix y sus herederos (Linux, macOS). Dominarla multiplica la productividad porque:

- **Composición:** los programas CLI leen de stdin y escriben a stdout, lo que permite encadenarlos con `|` (pipe)
- **Automatización:** cualquier secuencia de comandos puede guardarse en un script y reproducirse sin intervención humana
- **Reproducibilidad:** un comando es exacto y documentable; un clic en un menú gráfico no lo es
- **Velocidad:** para tareas repetitivas sobre archivos o texto, la CLI es órdenes de magnitud más rápida que la GUI

## Conceptos básicos

| Concepto | Descripción |
|---|---|
| `stdin` | Entrada estándar — lo que el programa lee (por defecto, el teclado) |
| `stdout` | Salida estándar — lo que el programa escribe (por defecto, el terminal) |
| `stderr` | Salida de errores — mensajes de error, separados de stdout |
| pipe `\|` | Conecta stdout de un programa con stdin del siguiente |
| argumento | Valor que se pasa al programa tras el nombre del comando |
| flag / opción | Argumento que empieza por `-` o `--` y modifica el comportamiento |
| exit code | Número que devuelve el programa al terminar: 0 = éxito, ≠0 = error |

## Ejemplo de composición con pipes

```bash
rg "error" logs/ | sort | uniq -c | sort -rn | head -10
```

Esto encadena cuatro programas: buscar líneas con "error", ordenarlas, contar duplicados, reordenar por frecuencia y mostrar solo las 10 primeras — sin que ninguno de los cuatro sepa nada de los demás.

## Herramientas CLI en esta wiki

- [[ripgrep]] — búsqueda de texto ultrarrápida en archivos
- [[ollama]] — ejecución de LLMs locales desde el terminal
- [[qmd]] — búsqueda híbrida BM25+vector sobre la wiki

## Conexiones

- Relacionado con [[local-first]] — las herramientas CLI suelen almacenar datos localmente
- Base sobre la que se construyen herramientas como [[ripgrep]], [[ollama]], [[qmd]]

## Fuentes

- Raymond, Eric S. *The Art of Unix Programming* (2003) — filosofía de herramientas pequeñas y componibles
- `man bash` — el manual de referencia en cualquier sistema Unix
