#!/usr/bin/env bash
# lint.sh — Auditoría LINT de WikiJuanan (operación definida en CLAUDE.md)
# Revisa: links rotos, páginas huérfanas, conteo del índice, naming y schema.
# Uso: ./scripts/lint.sh   (exit 0 = limpio, exit 1 = hay issues)

set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NOTES="$ROOT/notes"
cd "$NOTES" || { echo "No existe $NOTES"; exit 2; }

issues=0
# Ficheros especiales que se excluyen de las comprobaciones de página wiki.
is_special() {
  case "$1" in
    index.md|log.md|_*) return 0 ;;
    *) return 1 ;;
  esac
}

echo "🔍 LINT WikiJuanan — $(date +%Y-%m-%d)"
echo "─────────────────────────────────────"

# 1. Links rotos ([[x]] sin x.md). Maneja la sintaxis de alias [[destino|texto]]
#    (solo cuenta el destino). Se excluye [[concepto]] (ejemplo de sintaxis) y
#    los ficheros meta (_*), que contienen wikilinks de ejemplo en su documentación.
echo "▸ Links rotos"
broken=0
scan_files=$(ls *.md | grep -v '^_' | grep -v '^log\.md$' | grep -v '^index\.md$')
# Se lee línea a línea (no `for ... in $(...)`) para no romper en alias con espacios.
while IFS= read -r link; do
  [ -z "$link" ] && continue
  link="${link%%|*}"                 # descarta el alias tras '|'
  [ "$link" = "concepto" ] && continue
  if [ ! -f "${link}.md" ]; then
    echo "  ✗ [[${link}]] sin fichero"
    broken=$((broken+1)); issues=$((issues+1))
  fi
done < <(grep -rho '\[\[[^]]*\]\]' $scan_files | sed 's/\[\[//;s/\]\]//' | sort -u)
[ "$broken" = 0 ] && echo "  ✓ ninguno"

# 2. Páginas huérfanas (sin links entrantes).
echo "▸ Páginas huérfanas"
orphans=0
for f in *.md; do
  is_special "$f" && continue
  name="${f%.md}"
  count=$(grep -rl "\[\[${name}\]\]" *.md 2>/dev/null | grep -v "^${f}$" | wc -l | tr -d ' ')
  if [ "$count" = "0" ]; then
    echo "  ✗ $f (0 links entrantes)"
    orphans=$((orphans+1)); issues=$((issues+1))
  fi
done
[ "$orphans" = 0 ] && echo "  ✓ ninguna"

# 3. Conteo del índice vs ficheros reales.
echo "▸ Conteo del índice"
real=$(ls *.md | grep -vx 'index.md' | grep -vx 'log.md' | grep -vc '^_')
declared=$(grep -oE '[0-9]+ páginas indexadas' index.md | grep -oE '^[0-9]+' || echo "?")
if [ "$declared" = "$real" ]; then
  echo "  ✓ $real páginas (index coincide)"
else
  echo "  ✗ index dice '$declared' pero hay $real páginas de contenido"
  issues=$((issues+1))
fi

# 4. Naming inválido (espacios o mayúsculas en el nombre de fichero).
echo "▸ Naming de ficheros"
badnames=0
for f in *.md; do
  if echo "$f" | grep -qE '[[:space:]A-Z]'; then
    echo "  ✗ '$f' (espacios o mayúsculas — debe ser kebab-case)"
    badnames=$((badnames+1)); issues=$((issues+1))
  fi
done
[ "$badnames" = 0 ] && echo "  ✓ todos en kebab-case"

# 5. Schema: cada página debe tener ## Fuentes.
echo "▸ Schema (## Fuentes)"
noschema=0
for f in *.md; do
  is_special "$f" && continue
  if ! grep -q '^## Fuentes' "$f"; then
    echo "  ✗ $f sin sección '## Fuentes'"
    noschema=$((noschema+1)); issues=$((issues+1))
  fi
done
[ "$noschema" = 0 ] && echo "  ✓ todas tienen ## Fuentes"

echo "─────────────────────────────────────"
if [ "$issues" = 0 ]; then
  echo "✅ Sin issues. Wiki conforme."
  exit 0
else
  echo "⚠️  $issues issue(s) detectado(s)."
  exit 1
fi
