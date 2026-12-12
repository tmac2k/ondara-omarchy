#!/usr/bin/env bash
# Installs the Ondara themes into Omarchy.
#
#   ./install.sh                     install all 34 themes
#   ./install.sh dracula fjord       install only these
#   ./install.sh --set neon          install all, then switch to Ondara Neon
#   ./install.sh --uninstall         remove every Ondara theme
#   ./install.sh --custom <git-url>  install all, plus a custom theme collection
#   ./install.sh --no-custom         remove what a custom collection added
#
# Each theme lands in ~/.config/omarchy/themes/ondara-<name> and shows up in
# Omarchy's theme menu as "Ondara <Name>". Themes that share a name with one
# of Omarchy's own get a name of their own (Nord is "Ondara Fjord"). Without
# --custom, nothing outside those folders is touched, and no code from the
# download is run except ondara-themes' own exporter (tools/export-omarchy.py,
# standard-library Python).
#
# A custom collection is a git repository with an ondara-themes.json (see
# github.com/tmac2k/ondara-custom-themes), cloned with your own git
# credentials, so it can be private. Its URL is remembered, and every later
# run syncs it again. Only colors, light.mode and images are taken from it.
set -euo pipefail

# The ondara-themes release to install. The download is checked against this
# SHA-256 before anything is unpacked.
THEMES_VERSION="0.8.1"
THEMES_SHA256="f28a2cdd125c4d7129cae3c40ef7e87901c2d3757f0c8c119105ff4fe9e18123"
THEMES_URL="https://github.com/tmac2k/ondara-themes/archive/refs/tags/v${THEMES_VERSION}.tar.gz"

DEST="${OMARCHY_THEMES_DIR:-$HOME/.config/omarchy/themes}"
MARKER=".ondara-export"   # the exporter writes this into every folder it creates
BACKGROUNDS="${OMARCHY_BACKGROUNDS_DIR:-$HOME/.config/omarchy/backgrounds}"
CUSTOM_REPO_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/ondara-omarchy/custom-repo"
CUSTOM_RECORD="${XDG_STATE_HOME:-$HOME/.local/state}/ondara-omarchy/custom-themes.json"

bold=$'\e[1m'; dim=$'\e[2m'; green=$'\e[32m'; red=$'\e[31m'; reset=$'\e[0m'
[[ -t 1 ]] || { bold=""; dim=""; green=""; red=""; reset=""; }
say()  { printf '%s\n' "$*"; }
ok()   { printf '%s✓%s %s\n' "$green" "$reset" "$*"; }
die()  { printf '%s✗%s %s\n' "$red" "$reset" "$*" >&2; exit 1; }

usage() { sed -n '2,21p' "$0" | sed 's/^# \{0,1\}//'; }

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
  remove_custom
}

# The custom-collection helper: custom_helper sync <url> [old=new …] | remove.
custom_helper() {
  local action="$1"; shift
  python3 -I - "$action" "$DEST" "$BACKGROUNDS" "$CUSTOM_RECORD" "$(current_theme || true)" "$@" <<'PY'
# Syncs a custom theme collection (a git repository with ondara-themes.json)
# into Omarchy. Nothing from the collection is run: only colors, light.mode
# and images are copied, and everything copied is listed in a record so a
# later sync or `remove` takes away exactly what was added.
# Arguments: <action> <themes dir> <backgrounds dir> <record> <current theme>,
# then for sync: <url> [old=new …] (Ondara themes renamed since a release).
import json, os, re, shutil, subprocess, sys, tempfile

MARK = ".ondara-custom"
SLUG = re.compile(r"^[a-z0-9][a-z0-9-]*$")
IMAGE = re.compile(r"^[^./][^/]*\.(jpe?g|png|webp)$", re.I)
COLOR = re.compile(r'^\s*([a-z][a-z0-9_]*)\s*=\s*"(#[0-9a-fA-F]{6})"\s*$')
GITHUB = re.compile(r"^https://github\.com/([A-Za-z0-9_.-]+)/([A-Za-z0-9_.-]+?)(\.git)?/?$")
GIT_ENV = dict(os.environ, GIT_TERMINAL_PROMPT="0", GIT_ALLOW_PROTOCOL="https:ssh:file")

action, themes_dir, bg_dir, record_path, current = sys.argv[1:6]
args = sys.argv[6:]


def warn(msg):
    print(f"  ! {msg}", file=sys.stderr)


def load_record():
    try:
        with open(record_path) as f:
            r = json.load(f)
        return {"themes": list(r.get("themes", [])), "backgrounds": list(r.get("backgrounds", []))}
    except FileNotFoundError:
        return {"themes": [], "backgrounds": []}


def save_record(url, themes, backgrounds):
    if not themes and not backgrounds and url is None:
        if os.path.exists(record_path):
            os.remove(record_path)
        return
    os.makedirs(os.path.dirname(record_path), exist_ok=True)
    tmp = record_path + ".tmp"
    with open(tmp, "w") as f:
        json.dump({"url": url, "themes": sorted(themes), "backgrounds": sorted(backgrounds)}, f, indent=2)
        f.write("\n")
    os.replace(tmp, record_path)


def git(*a, cwd=None):
    return subprocess.run(["git", *a], cwd=cwd, env=GIT_ENV, stdin=subprocess.DEVNULL,
                          stdout=subprocess.DEVNULL, stderr=subprocess.PIPE, text=True)


def clone(url, dest, ref=None):
    if ref:
        if git("clone", "--depth", "1", "--quiet", "--branch", ref, "--", url, dest).returncode == 0:
            return True
        shutil.rmtree(dest, ignore_errors=True)
        # A commit rather than a branch or tag.
        os.makedirs(dest)
        steps = [("init", "--quiet"), ("remote", "add", "origin", "--", url),
                 ("fetch", "--depth", "1", "--quiet", "origin", ref), ("checkout", "--quiet", "FETCH_HEAD")]
        for step in steps:
            r = git(*step, cwd=dest)
            if r.returncode:
                warn(r.stderr.strip() or f"git {step[0]} failed")
                return False
        return True
    r = git("clone", "--depth", "1", "--quiet", "--", url, dest)
    if r.returncode:
        warn(r.stderr.strip() or "git clone failed")
    return r.returncode == 0


def inside(root, rel):
    """root/rel, if it is a real folder inside root reached without a symlink."""
    path = root
    for part in rel.split("/"):
        if part in ("", ".", ".."):
            return None
        path = os.path.join(path, part)
        if os.path.islink(path):
            return None
    return path if os.path.isdir(path) else None


def regular(path):
    return os.path.isfile(path) and not os.path.islink(path)


def images(folder):
    bg = os.path.join(folder, "backgrounds")
    if not os.path.isdir(bg) or os.path.islink(bg):
        return []
    return sorted(n for n in os.listdir(bg) if IMAGE.match(n) and regular(os.path.join(bg, n)))


def colors(folder):
    """colors.toml kept to its #rrggbb keys, or one made from alacritty.toml."""
    src = os.path.join(folder, "colors.toml")
    if not regular(src) and regular(os.path.join(folder, "alacritty.toml")) and shutil.which("omarchy-theme-colors-from-alacritty"):
        scratch = tempfile.mkdtemp(dir=os.path.dirname(folder.rstrip("/")) or None)
        shutil.copyfile(os.path.join(folder, "alacritty.toml"), os.path.join(scratch, "alacritty.toml"))
        subprocess.run(["omarchy-theme-colors-from-alacritty", scratch], stdin=subprocess.DEVNULL,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        src = os.path.join(scratch, "colors.toml")
    if not regular(src) or os.path.getsize(src) > 65536:
        return None
    keep = {}
    with open(src, errors="replace") as f:
        for line in f:
            m = COLOR.match(line)
            if m:
                keep[m.group(1)] = m.group(2).lower()
    if "background" not in keep or "foreground" not in keep:
        return None
    return "".join(f'{k} = "{v}"\n' for k, v in keep.items())


def slugify(text):
    return re.sub(r"-+", "-", re.sub(r"[^a-z0-9]+", "-", text.lower())).strip("-")


def ours(name):
    return regular(os.path.join(themes_dir, name, MARK))


def write_theme(name, folder, palette, source):
    """Writes themes_dir/name from folder, replacing only a folder of ours."""
    dest = os.path.join(themes_dir, name)
    tmp = os.path.join(themes_dir, f".{name}.ondara-tmp")
    shutil.rmtree(tmp, ignore_errors=True)
    os.makedirs(os.path.join(tmp, "backgrounds"))
    with open(os.path.join(tmp, "colors.toml"), "w") as f:
        f.write(f"# From {source}, synced by ondara-omarchy's install.sh --custom.\n" + palette)
    if regular(os.path.join(folder, "light.mode")):
        open(os.path.join(tmp, "light.mode"), "w").close()
    for n in ("preview.png", "preview.jpg"):
        if regular(os.path.join(folder, n)):
            shutil.copyfile(os.path.join(folder, n), os.path.join(tmp, n))
    for n in images(folder):
        shutil.copyfile(os.path.join(folder, "backgrounds", n), os.path.join(tmp, "backgrounds", n))
    with open(os.path.join(tmp, MARK), "w") as f:
        f.write(source + "\n")
    if os.path.lexists(dest):
        shutil.rmtree(dest)
    os.replace(tmp, dest)


def remove_stale(old, themes, backgrounds):
    """Removes what the last sync added that this one didn't; returns what stays."""
    kept = []
    for name in old["themes"]:
        if name in themes or not SLUG.match(name):
            continue
        if name == current:
            warn(f"keeping {name} because you're using it; switch to another theme and run this again to remove it")
            kept.append(name)
        elif ours(name):
            shutil.rmtree(os.path.join(themes_dir, name))
            print(f"  removed {name}")
    for rel in old["backgrounds"]:
        if rel in backgrounds or rel.count("/") != 1 or ".." in rel:
            continue
        path = os.path.join(bg_dir, rel)
        if regular(path):
            os.remove(path)
            print(f"  removed wallpaper {rel}")
        try:
            os.rmdir(os.path.dirname(path))
        except OSError:
            pass
    return kept


def sync(url, renames):
    old = load_record()
    work = tempfile.mkdtemp(prefix="ondara-custom-")
    try:
        repo = os.path.join(work, "collection")
        if not clone(url, repo):
            return 1
        manifest = os.path.join(repo, "ondara-themes.json")
        if not regular(manifest):
            warn("the repository has no ondara-themes.json at its root")
            return 1
        with open(manifest) as f:
            m = json.load(f)
        if m.get("version") != 1:
            warn(f"ondara-themes.json is version {m.get('version')!r}; this installer reads version 1")
            return 1

        themes, backgrounds = [], []

        def keep_old_theme(name):
            if name in old["themes"] and ours(name):
                themes.append(name)

        for e in m.get("themes") or []:
            path = e.get("path", "")
            if not isinstance(path, str) or not re.match(r"^themes/[a-z0-9][a-z0-9-]*$", path):
                warn(f"skipping a theme with path {path!r}")
                continue
            folder = inside(repo, path)
            if not folder:
                warn(f"skipping {path}: no such folder")
                continue
            base = e.get("extends")
            if base is not None:
                if not isinstance(base, str) or not SLUG.match(base):
                    warn(f"skipping {path}: extends {base!r} isn't a theme id")
                    continue
                target = renames.get(f"ondara-{base}", f"ondara-{base}")
                if not os.path.isdir(os.path.join(themes_dir, target)):
                    warn(f"skipping {path}: {target} isn't installed")
                    continue
                os.makedirs(os.path.join(bg_dir, target), exist_ok=True)
                for n in images(folder):
                    rel = f"{target}/{n}"
                    dst = os.path.join(bg_dir, rel)
                    if os.path.lexists(dst) and rel not in old["backgrounds"]:
                        warn(f"leaving {dst} alone: it was already there")
                        continue
                    shutil.copyfile(os.path.join(folder, "backgrounds", n), dst)
                    backgrounds.append(rel)
                    print(f"  wallpaper {rel}")
                continue
            name = slugify(e["name"]) if isinstance(e.get("name"), str) and slugify(e["name"]) else path.split("/")[1]
            if not SLUG.match(name) or name in themes:
                warn(f"skipping {path}: {name!r} can't be used as a theme name")
                continue
            if os.path.lexists(os.path.join(themes_dir, name)) and not ours(name):
                warn(f"skipping {path}: a theme called {name} is already installed")
                continue
            palette = colors(folder)
            if not palette:
                warn(f"skipping {path}: its colors.toml needs #rrggbb background and foreground")
                keep_old_theme(name)
                continue
            write_theme(name, folder, palette, f"{url} {path}")
            themes.append(name)
            print(f"  {name}")

        for i, e in enumerate(m.get("omarchy") or []):
            url_e, ref, sub = e.get("url"), e.get("ref"), e.get("path")
            g = GITHUB.match(url_e) if isinstance(url_e, str) else None
            if not g:
                warn(f"skipping Omarchy theme {url_e!r}: not a https://github.com/<owner>/<repo> URL")
                continue
            if ref is not None and (not isinstance(ref, str) or not re.match(r"^[A-Za-z0-9][A-Za-z0-9._/-]*$", ref)):
                warn(f"skipping {url_e}: ref {ref!r} isn't a branch, tag or commit")
                continue
            if isinstance(e.get("name"), str) and slugify(e["name"]):
                name = slugify(e["name"])
            elif sub:
                name = slugify(str(sub))
            else:
                name = slugify(re.sub(r"-theme$", "", re.sub(r"^omarchy-", "", g.group(2).lower())))
            if not SLUG.match(name) or name in themes:
                warn(f"skipping {url_e}: {name!r} can't be used as a theme name")
                continue
            if os.path.lexists(os.path.join(themes_dir, name)) and not ours(name):
                print(f"  {name} is already installed; leaving it as it is")
                continue
            src = os.path.join(work, f"omarchy-{i}")
            if not clone(f"https://github.com/{g.group(1)}/{g.group(2)}", src, ref):
                warn(f"couldn't download {url_e}; keeping what was there")
                keep_old_theme(name)
                continue
            folder = inside(src, sub) if sub else src
            palette = colors(folder) if folder else None
            if not palette:
                warn(f"skipping {url_e}: no colors.toml (or alacritty.toml) with a background and foreground")
                keep_old_theme(name)
                continue
            write_theme(name, folder, palette, url_e + (f" {ref}" if ref else "") + (f" {sub}" if sub else ""))
            themes.append(name)
            print(f"  {name}")

        themes += remove_stale(old, themes, backgrounds)
        save_record(url, themes, backgrounds)
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


def remove():
    old = load_record()
    kept = remove_stale(old, [], [])
    save_record(None, kept, [])
    if not kept:
        print("  custom collection removed")
    return 0


if action == "sync":
    sys.exit(sync(args[0], dict(a.split("=", 1) for a in args[1:] if "=" in a)))
elif action == "remove":
    sys.exit(remove())
sys.exit(f"unknown action {action}")
PY
}

remove_custom() {
  [[ -f "$CUSTOM_RECORD" || -f "$CUSTOM_REPO_FILE" ]] || return 0
  command -v python3 >/dev/null 2>&1 || die "python3 is missing. Install it with: sudo pacman -S python"
  custom_helper remove || die "Couldn't remove the custom collection."
  rm -f "$CUSTOM_REPO_FILE"
  ok "Removed the custom theme collection"
}

set_theme=""
custom_repo=""
ids=()
while (($#)); do
  case "$1" in
    -h|--help)   usage; exit 0 ;;
    --uninstall) uninstall; exit 0 ;;
    --no-custom) remove_custom; exit 0 ;;
    --custom)    [[ $# -ge 2 && -n "$2" ]] || die "--custom needs a git URL, e.g. --custom git@github.com:you/your-themes.git"
                 [[ "$2" != -* ]] || die "That isn't a git URL: $2"
                 custom_repo="$2"; shift ;;
    --set)       [[ $# -ge 2 ]] || die "--set needs a theme id, e.g. --set neon"
                 set_theme="${2#ondara-}"; shift ;;
    -*)          die "unknown option: $1 (see --help)" ;;
    *)           ids+=("${1#ondara-}") ;;
  esac
  shift
done

[[ -n "$custom_repo" || ! -f "$CUSTOM_REPO_FILE" ]] || custom_repo="$(head -n 1 "$CUSTOM_REPO_FILE")"
needs=(curl tar python3); [[ -z "$custom_repo" ]] || needs+=(git)
for cmd in "${needs[@]}"; do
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

if [[ -n "$custom_repo" ]]; then
  say "Syncing custom themes from ${custom_repo}…"
  mapfile -t renames < <(python3 -I "$work/src/tools/export-omarchy.py" --renames | awk 'NF == 2 { print $1 "=" $2 }')
  custom_helper sync "$custom_repo" ${renames[@]+"${renames[@]}"} || die "Custom themes weren't synced; nothing of theirs was changed."
  mkdir -p "${CUSTOM_REPO_FILE%/*}"
  printf '%s\n' "$custom_repo" >"$CUSTOM_REPO_FILE"
  ok "Custom themes synced"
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
