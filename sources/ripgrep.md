**Ripgrep** (abreviado como `rg`) es una herramienta de [[línea de comandos]] ultrarrápida diseñada para buscar patrones de texto dentro de archivos. Funciona como una versión mucho más rápida, inteligente y moderna de los comandos tradicionales como `grep`

### ¿Por qué destaca Ripgrep?

- **Velocidad extrema:** Está escrito en el lenguaje de programación Rust y utiliza aceleración por hardware y un algoritmo de búsqueda avanzado. Puede escanear bases de código masivas en milisegundos.
- **Inteligencia predeterminada:** A diferencia de `grep`, Ripgrep ignora automáticamente los directorios ocultos (como `.git`) y omite automáticamente los archivos binarios o los archivos ignorados en tu archivo `.gitignore`
- **Búsqueda recursiva:** Busca en el directorio actual y en todas sus subcarpetas de forma predeterminada.
- **Compatibilidad:** Es multiplataforma y funciona a la perfección en **Linux, macOS y Windows**.

### Ejemplos de uso comunes

Se invoca mediante el comando `rg`. Algunos casos típicos incluyen:

- **Búsqueda básica:** Busca la palabra "error" en todos los archivos del directorio actual y subcarpetas:
    `rg error`
- **Excluir extensiones:** Busca la cadena "login" en todo tu código, pero ignora los archivos `.json`:
    `rg login --glob "!*.json"`
- **Buscar por tipo de archivo:** Busca la palabra "function" únicamente en archivos JavaScript:
    `rg function -t js`

### Referencias

 - https://github.com/BurntSushi/ripgrep
