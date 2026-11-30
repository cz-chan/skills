#!/bin/sh
# Instala una skill de cz-chan/skills en el proyecto actual.
#   curl -fsSL https://skills.c12z.io/install.sh | sh -s <skill> [carpeta...] [--link <carpeta>]
# <skill>: ruta dentro de skills/ ("code-mentor", "frontend/react-hooks").
# [carpeta...]: uno o más destinos, por defecto .claude/skills. Si la skill ya existe, la reemplaza.
# --link <carpeta>: ahí pone un symlink a la copia de la primera carpeta (p. ej. .claude → .agents),
#   así hay una sola copia para todos los agentes. Si no se puede enlazar, copia.
set -eu

REPO="cz-chan/skills"
BRANCH="main"

skill="${1:?uso: sh -s <skill> [carpeta...] [--link <carpeta>]}"
shift
# Separa --link del resto; las carpetas quedan en "$@".
link=""
n=$#
while [ "$n" -gt 0 ]; do
	arg="$1"; shift; n=$((n - 1))
	if [ "$arg" = "--link" ]; then
		link="${1:?falta la carpeta de --link}"; shift; n=$((n - 1))
	else
		set -- "$@" "$arg"
	fi
done
[ $# -gt 0 ] || set -- .claude/skills

case "$skill" in
	"" | /* | *..*) echo "skill no válida: $skill" >&2; exit 1 ;;
esac

name="${skill##*/}"
# El tarball tiene raíz "skills-<rama>/skills/"; se quitan esas 2 más los segmentos de categoría.
strip=$(($(printf '%s' "$skill" | tr -cd / | wc -c) + 2))

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://codeload.github.com/$REPO/tar.gz/$BRANCH" |
	tar -xz -C "$tmp" --strip-components="$strip" "skills-$BRANCH/skills/$skill" 2>/dev/null ||
	{ echo "skill no encontrada: $skill" >&2; exit 1; }
[ -f "$tmp/$name/SKILL.md" ] || { echo "skill no encontrada: $skill" >&2; exit 1; }

# Quita credits y links del frontmatter (son para la web); metadata y el resto se quedan.
md="$tmp/$name/SKILL.md"
awk '
	NR == 1 && /^---$/ { fm = 1; print; next }
	fm && /^---$/ { fm = 0; skip = 0; print; next }
	fm && /^(credits|links):/ { skip = 1; next }
	fm && skip && /^[[:space:]-]/ { next }
	{ skip = 0; print }
' "$md" >"$md.tmp" && mv "$md.tmp" "$md"

# Una sola descarga, copiada a cada destino.
for dir in "$@"; do
	mkdir -p "$dir"
	rm -rf "${dir:?}/$name"
	cp -R "$tmp/$name" "$dir/"
	echo "✓ $name → $dir/$name"
done

if [ -n "$link" ]; then
	real="${1%/}/$name"
	# Ruta relativa si ambas lo son (sigue valiendo si se mueve el proyecto); si no, absoluta.
	case "$link" in /* | *..*) rel=false ;; *) rel=true ;; esac
	case "$1" in /* | *..*) rel=false ;; esac
	if $rel; then
		up=""
		for seg in $(printf '%s' "${link%/}" | tr / ' '); do
			[ "$seg" = "." ] || up="../$up"
		done
		target="$up$real"
	else
		target="$(cd "$1" && pwd)/$name"
	fi
	mkdir -p "$link"
	# Sin barra final: si ya es un symlink, se borra el enlace, no su destino.
	rm -rf "${link:?}/$name"
	if ln -s "$target" "$link/$name" 2>/dev/null; then
		echo "✓ $name → $link/$name (symlink → $real)"
	else
		cp -R "$tmp/$name" "$link/"
		echo "✓ $name → $link/$name (copia: no se pudo crear el symlink)"
	fi
fi
