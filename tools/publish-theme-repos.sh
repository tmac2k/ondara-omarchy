#!/usr/bin/env bash
# Builds one git repo per Ondara theme, so each can be installed with
#   omarchy theme install https://github.com/<owner>/omarchy-ondara-<id>-theme
#
#   tools/publish-theme-repos.sh                    build every theme repo locally, push nothing
#   tools/publish-theme-repos.sh neon nord          build only these
#   tools/publish-theme-repos.sh --publish neon     build, then create/update the GitHub repo(s)
#   tools/publish-theme-repos.sh --out DIR ...      build into DIR (default: a temp folder)
#
# Uses the same pinned ondara-themes release as install.sh. Publishing needs
# `gh` signed in. A repo that already exists is updated with a new commit
# (only when something changed); its history is never rewritten.
set -euo pipefail

HERE="$(cd "$(dirname "$0")/.." && pwd)"
OWNER="${OWNER:-tmac2k}"

# The release install.sh pins, read from it so the two never drift apart.
THEMES_VERSION="$(sed -n 's/^THEMES_VERSION="\(.*\)"$/\1/p' "$HERE/install.sh")"
THEMES_SHA256="$(sed -n 's/^THEMES_SHA256="\(.*\)"$/\1/p' "$HERE/install.sh")"
THEMES_URL="https://github.com/tmac2k/ondara-themes/archive/refs/tags/v${THEMES_VERSION}.tar.gz"

die() { printf '✗ %s\n' "$*" >&2; exit 1; }
say() { printf '%s\n' "$*"; }

publish=false
out=""
ids=()
while (($#)); do
  case "$1" in
    --publish) publish=true ;;
    --out)     [[ $# -ge 2 ]] || die "--out needs a folder"; out="$2"; shift ;;
    -h|--help) sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*)        die "unknown option: $1" ;;
    *)         ids+=("${1#ondara-}") ;;
  esac
  shift
done

[[ -n $THEMES_VERSION && -n $THEMES_SHA256 ]] || die "Couldn't read the pinned release from install.sh"
if $publish; then
  command -v gh >/dev/null || die "gh is missing (brew install gh, then gh auth login)"
  gh auth status >/dev/null 2>&1 || die "gh isn't signed in (gh auth login)"
fi
if command -v sha256sum >/dev/null 2>&1; then sha() { sha256sum "$1" | cut -d' ' -f1; }
else sha() { shasum -a 256 "$1" | cut -d' ' -f1; }
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
out="${out:-$work/repos}"
mkdir -p "$out"

say "Downloading ondara-themes ${THEMES_VERSION}…"
curl -fsSL --retry 2 -o "$work/themes.tar.gz" "$THEMES_URL"
[[ "$(sha "$work/themes.tar.gz")" == "$THEMES_SHA256" ]] || die "Checksum mismatch; stopping."
mkdir "$work/src"
tar -xzf "$work/themes.tar.gz" -C "$work/src" --strip-components=1
python3 -I "$work/src/tools/export-omarchy.py" "$work/export" ${ids[@]+"${ids[@]}"} >/dev/null

# Themes renamed so they don't share a name with an Omarchy theme, as
# "ondara-<old> ondara-<new>" lines (empty for releases before the renames).
renames="$(python3 -I "$work/src/tools/export-omarchy.py" --renames 2>/dev/null || true)"
old_id_of() { awk -v n="ondara-$1" '$2 == n { sub(/^ondara-/, "", $1); print $1 }' <<<"$renames"; }
source_name() { sed -n 's/^name = "\(.*\)"$/\1/p' "$work/src/themes/$1/colors.toml" | head -1; }
# The "Based on" column of this repo's README theme table, by theme id.
based_on_of() { awk -F' *[|] *' -v cmd="\`omarchy theme set ondara-$1\`" '$5 == cmd { print $3; exit }' "$HERE/README.md"; }
title() { awk -F- '{ for (i = 1; i <= NF; i++) $i = toupper(substr($i, 1, 1)) substr($i, 2); print }' <<<"$1"; }

write_readme() {
  local id="$1" name="$2" based_on="$3" repo="$4" dir="$5" mode="dark" preview about
  [[ -f $dir/light.mode ]] && mode="light"
  preview="$(cd "$dir" && find backgrounds -maxdepth 1 -type f | LC_ALL=C sort | head -1)"
  if [[ -n $based_on ]]; then
    about="[Ondara](https://github.com/tmac2k/ondara-gnome)'s take on **$based_on**"
  else
    about="The **$name** theme from [Ondara](https://github.com/tmac2k/ondara-gnome)"
  fi
  cat >"$dir/README.md" <<EOF
# Ondara $name for Omarchy

$about
($mode), with its wallpapers, for [Omarchy](https://omarchy.org).

![Ondara $name]($preview)

## Install

\`\`\`sh
omarchy theme install https://github.com/$OWNER/$repo
\`\`\`

That installs the theme and switches to it. Switch back to it any time with:

\`\`\`sh
omarchy theme set ondara-$id
\`\`\`

**Super + Ctrl + Space** steps through its wallpapers, and
\`omarchy theme update\` keeps it up to date.

Want all 34 Ondara themes? See
[ondara-omarchy](https://github.com/tmac2k/ondara-omarchy).

## License

GPL-2.0-or-later. Built from
[ondara-themes](https://github.com/tmac2k/ondara-themes) $THEMES_VERSION,
which credits the authors of the palettes it adapts.
EOF
}

built=()
for src in "$work/export"/ondara-*/; do
  src="${src%/}"; id="${src##*/ondara-}"
  repo="omarchy-ondara-$id-theme"
  dir="$out/$repo"
  old_id="$(old_id_of "$id")"
  if [[ -n $old_id && -f $work/src/themes/$old_id/colors.toml ]]; then
    # 0.6.0: the folder still had the palette's id and name.
    name="$(title "$id")"; based_on="$(source_name "$old_id")"
  elif [[ -n $old_id ]]; then
    # 0.7.0 on: the folder and name are Ondara's; the palette is in the README.
    name="$(source_name "$id")"; based_on="$(based_on_of "$id")"
  else
    name="$(source_name "$id")"; based_on=""
  fi
  [[ -n $name ]] || die "No name for $id"

  # A theme renamed since its repo was made: rename the repo too. GitHub
  # redirects the old URL to the new one.
  if $publish && [[ -n $old_id ]] && ! gh repo view "$OWNER/$repo" >/dev/null 2>&1 &&
    gh repo view "$OWNER/omarchy-ondara-$old_id-theme" >/dev/null 2>&1; then
    gh repo rename "$repo" -R "$OWNER/omarchy-ondara-$old_id-theme" --yes >/dev/null
    say "  omarchy-ondara-$old_id-theme renamed to $repo"
  fi

  if $publish && gh repo view "$OWNER/$repo" >/dev/null 2>&1; then
    rm -rf "$dir"
    git clone -q "git@github.com:$OWNER/$repo.git" "$dir"
  else
    rm -rf "$dir"; mkdir -p "$dir"
    git -C "$dir" init -q -b main
  fi

  # Replace everything but .git with the fresh export.
  find "$dir" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
  cp -R "$src/." "$dir/"
  # Omarchy drops .lua from themes installed from git (and warns about it).
  rm -f "$dir"/*.lua
  cp "$HERE/LICENSE" "$dir/LICENSE"
  write_readme "$id" "$name" "$based_on" "$repo" "$dir"

  git -C "$dir" add -A
  if git -C "$dir" diff --cached --quiet; then
    say "  $repo: unchanged"
  else
    git -C "$dir" commit -q -m "Ondara $name from ondara-themes $THEMES_VERSION"
    say "  $repo: built"
  fi
  built+=("$id")

  if $publish; then
    description="Ondara $name theme for Omarchy: omarchy theme install https://github.com/$OWNER/$repo"
    if ! gh repo view "$OWNER/$repo" >/dev/null 2>&1; then
      gh repo create "$OWNER/$repo" --public --description "$description" \
        --homepage "https://github.com/tmac2k/ondara-omarchy" >/dev/null
      gh repo edit "$OWNER/$repo" --add-topic omarchy --add-topic omarchy-theme --add-topic ondara >/dev/null
      git -C "$dir" remote add origin "git@github.com:$OWNER/$repo.git"
    else
      gh repo edit "$OWNER/$repo" --description "$description" >/dev/null
    fi
    git -C "$dir" push -q -u origin main
    say "  → https://github.com/$OWNER/$repo"
  fi
done

say "${#built[@]} theme repo(s) in $out"
$publish || say "Nothing pushed. Add --publish to create/update them on GitHub."
