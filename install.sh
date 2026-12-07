#!/usr/bin/env bash
# Installs the Ondara themes into Omarchy.
#
#   ./install.sh                     install all 33 themes
#   ./install.sh dracula fjord       install only these
#   ./install.sh --set neon          install all, then switch to Ondara Neon
#   ./install.sh --uninstall         remove every Ondara theme
#
# Each theme lands in ~/.config/omarchy/themes/ondara-<name> and shows up in
# Omarchy's theme menu as "Ondara <Name>". Themes that share a name with one
# of Omarchy's own get a name of their own (Nord is "Ondara Fjord"). Nothing
# outside those folders is touched, and no code from the download is run
# except ondara-themes' own exporter (tools/export-omarchy.py, standard-library
# Python).
set -euo pipefail

# The ondara-themes release to install. The download is checked against this
# SHA-256 before anything is unpacked.
THEMES_VERSION="0.6.0"
THEMES_SHA256="6a62577ea067d25b8a7901174037a758fb7ffbb1f09bbe8d7ec6b2ac62557f14"
THEMES_URL="https://github.com/tmac2k/ondara-themes/archive/refs/tags/v${THEMES_VERSION}.tar.gz"

DEST="${OMARCHY_THEMES_DIR:-$HOME/.config/omarchy/themes}"
MARKER=".ondara-export"   # the exporter writes this into every folder it creates

bold=$'\e[1m'; dim=$'\e[2m'; green=$'\e[32m'; red=$'\e[31m'; reset=$'\e[0m'
[[ -t 1 ]] || { bold=""; dim=""; green=""; red=""; reset=""; }
say()  { printf '%s\n' "$*"; }
ok()   { printf '%s✓%s %s\n' "$green" "$reset" "$*"; }
die()  { printf '%s✗%s %s\n' "$red" "$reset" "$*" >&2; exit 1; }

usage() { sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'; }

current_theme() {
  # Omarchy writes the name to a file (under ~/.local/state since 3.x, under
  # ~/.config before); older releases symlink the theme folder.
  local cur
  for cur in "$HOME/.local/state/omarchy/current" "$HOME/.config/omarchy/current"; do
    if [[ -f "$cur/theme.name" ]]; then cat "$cur/theme.name"; return
    elif [[ -L "$cur/theme" ]]; then basename "$(readlink "$cur/theme")"; return
    fi
  done
}

uninstall() {
  local current; current="$(current_theme || true)"
  if [[ "$current" == ondara-* ]]; then
    die "You're using $current right now. Switch to another theme first (Super + Ctrl + Shift + Space), then run this again."
  fi
  local n=0 dir
  shopt -s nullglob
  for dir in "$DEST"/ondara-*/; do
    [[ -f "$dir/$MARKER" ]] || { say "${dim}skipping ${dir%/} (not installed by this script)${reset}"; continue; }
    rm -rf "${dir%/}"
    n=$((n + 1))
  done
  ok "Removed $n Ondara theme(s) from $DEST"
}

set_theme=""
ids=()
while (($#)); do
  case "$1" in
    -h|--help)   usage; exit 0 ;;
    --uninstall) uninstall; exit 0 ;;
    --set)       [[ $# -ge 2 ]] || die "--set needs a theme id, e.g. --set neon"
                 set_theme="${2#ondara-}"; shift ;;
    -*)          die "unknown option: $1 (see --help)" ;;
    *)           ids+=("${1#ondara-}") ;;
  esac
  shift
done

for cmd in curl tar python3; do
  command -v "$cmd" >/dev/null 2>&1 || die "$cmd is missing. Install it with: sudo pacman -S ${cmd/python3/python}"
done
if command -v sha256sum >/dev/null 2>&1; then sha() { sha256sum "$1" | cut -d' ' -f1; }
else sha() { shasum -a 256 "$1" | cut -d' ' -f1; }
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

say "${bold}Ondara themes for Omarchy${reset} ${dim}(ondara-themes $THEMES_VERSION)${reset}"
say "Downloading…"
curl -fsSL --retry 2 -o "$work/themes.tar.gz" "$THEMES_URL" || die "Download failed: $THEMES_URL"
[[ "$(sha "$work/themes.tar.gz")" == "$THEMES_SHA256" ]] || die "The download's checksum doesn't match; not installing."
ok "Downloaded and verified"

mkdir "$work/src"
tar -xzf "$work/themes.tar.gz" -C "$work/src" --strip-components=1

say "Installing into ${DEST}…"
if ! python3 -I "$work/src/tools/export-omarchy.py" "$DEST" ${ids[@]+"${ids[@]}"} >"$work/out" 2>"$work/err"; then
  cat "$work/err" >&2
  die "Install failed."
fi
while read -r dir; do say "  ${dim}${dir##*/}${reset}"; done <"$work/out"
count=$(wc -l <"$work/out" | tr -d ' ')
ok "$count Ondara theme(s) installed"

# Themes renamed since an earlier release (ondara-nord is now ondara-fjord).
# The exporter has removed the old folders; follow the rename for --set, and
# move someone who was using an old name over to the new one.
renamed_to() {
  python3 -I "$work/src/tools/export-omarchy.py" --renames | awk -v old="$1" '$1 == old { print $2 }'
}
if [[ -n "$set_theme" && ! -d "$DEST/ondara-$set_theme" ]]; then
  new="$(renamed_to "ondara-$set_theme")"
  [[ -n "$new" ]] && set_theme="${new#ondara-}"
fi
current="$(current_theme || true)"
if [[ -z "$set_theme" && "$current" == ondara-* && ! -d "$DEST/$current" ]]; then
  new="$(renamed_to "$current")"
  if [[ -n "$new" && -d "$DEST/$new" ]]; then
    say "$current is now called ${bold}$new${reset}."
    set_theme="${new#ondara-}"
  fi
fi

if [[ -n "$set_theme" ]]; then
  [[ -d "$DEST/ondara-$set_theme" ]] || die "No theme called ondara-$set_theme was installed."
  command -v omarchy-theme-set >/dev/null 2>&1 || die "omarchy-theme-set not found; is this an Omarchy machine?"
  omarchy-theme-set "ondara-$set_theme"
  ok "Switched to ondara-$set_theme"
else
  say ""
  say "Pick one in Omarchy's theme menu: ${bold}Super + Ctrl + Shift + Space${reset}"
  example="$(grep -m1 -o 'ondara-neon$' "$work/out" || head -1 "$work/out")"
  say "or from a terminal:               ${bold}omarchy-theme-set ${example##*/}${reset}"
fi
