<h1 align="center">Ondara themes for Omarchy</h1>

<p align="center">
  <b>33 hand-tuned themes, wallpapers included, installed into <a href="https://omarchy.org">Omarchy</a> with one command.</b>
</p>

<p align="center">
  <img src="docs/images/hero.jpg" alt="The Neon theme" width="100%">
  <br>
  <sub>Shown: <b>Ondara Neon</b>, the default theme · <code>omarchy-theme-set ondara-neon</code></sub>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#use-a-theme">Use a theme</a> ·
  <a href="#the-themes">The themes</a> ·
  <a href="#update">Update</a> ·
  <a href="#uninstall">Uninstall</a>
</p>

These are the themes from [Ondara](https://github.com/tmac2k/ondara-gnome),
packaged for Omarchy. Each one gets its own name, `ondara-<id>` (shown as
"Ondara Tokyo Night" in the menu), so none clashes with Omarchy's own themes.

## Install

On your Omarchy machine, open a terminal and run:

```sh
git clone https://github.com/tmac2k/ondara-omarchy.git
cd ondara-omarchy
./install.sh
```

That's it. All 33 themes are now in Omarchy's theme menu.

<details>
<summary>Or without cloning, in one line</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/tmac2k/ondara-omarchy/main/install.sh | bash
```

</details>

## Use a theme

Open Omarchy's theme menu with **Super + Ctrl + Shift + Space** and pick
any theme starting with **Ondara**.

Or from a terminal:

```sh
omarchy-theme-set ondara-tokyo-night
```

Each theme comes with its own wallpapers. **Super + Ctrl + Space** steps
through them.

## The themes

Some of these share a name with a theme Omarchy ships, such as Nord, Gruvbox,
Tokyo Night and Catppuccin. They're Ondara's own versions with their own
colors and wallpapers, and they don't replace Omarchy's. Both show up in the
theme menu side by side: Omarchy's as "Nord", Ondara's as "Ondara Nord".

A few of them, as they look in Omarchy:

<table>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-tokyo-night.jpg" alt="Tokyo Night"><br>Ondara Tokyo Night</td>
    <td width="33%" align="center"><img src="docs/images/theme-catppuccin-latte.jpg" alt="Catppuccin Latte"><br>Ondara Catppuccin Latte</td>
    <td width="33%" align="center"><img src="docs/images/theme-dracula.jpg" alt="Dracula"><br>Ondara Dracula</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-gruvbox.jpg" alt="Gruvbox"><br>Ondara Gruvbox</td>
    <td width="33%" align="center"><img src="docs/images/theme-kanagawa.jpg" alt="Kanagawa"><br>Ondara Kanagawa</td>
    <td width="33%" align="center"><img src="docs/images/theme-everforest-light.jpg" alt="Everforest Light"><br>Ondara Everforest Light</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-nightfox.jpg" alt="Nightfox"><br>Ondara Nightfox</td>
    <td width="33%" align="center"><img src="docs/images/theme-rose-pine.jpg" alt="Rosé Pine"><br>Ondara Rosé Pine</td>
    <td width="33%" align="center"><img src="docs/images/theme-nord.jpg" alt="Nord"><br>Ondara Nord</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-solarized-dark.jpg" alt="Solarized Dark"><br>Ondara Solarized Dark</td>
    <td width="33%" align="center"><img src="docs/images/theme-monokai-pro.jpg" alt="Monokai Pro"><br>Ondara Monokai Pro</td>
    <td width="33%" align="center"><img src="docs/images/theme-hackerman.jpg" alt="Hackerman"><br>Ondara Hackerman</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-night-shift.jpg" alt="Night Shift"><br>Ondara Night Shift</td>
    <td width="33%" align="center"><img src="docs/images/theme-neon.jpg" alt="Neon"><br>Ondara Neon</td>
    <td width="33%" align="center"><img src="docs/images/theme-github-dark.jpg" alt="GitHub Dark"><br>Ondara GitHub Dark</td>
  </tr>
</table>

<details>
<summary><b>All 33 themes</b>, with the command for each</summary>

| Theme | Style | Command |
|---|---|---|
| Ondara Ayu Mirage | dark | `omarchy-theme-set ondara-ayu-mirage` |
| Ondara Catppuccin | dark | `omarchy-theme-set ondara-catppuccin` |
| Ondara Catppuccin Latte | light | `omarchy-theme-set ondara-catppuccin-latte` |
| Ondara Dark | dark | `omarchy-theme-set ondara-dark` |
| Ondara Dracula | dark | `omarchy-theme-set ondara-dracula` |
| Ondara Everforest | dark | `omarchy-theme-set ondara-everforest` |
| Ondara Everforest Light | light | `omarchy-theme-set ondara-everforest-light` |
| Ondara Flexoki Light | light | `omarchy-theme-set ondara-flexoki-light` |
| Ondara GitHub Dark | dark | `omarchy-theme-set ondara-github-dark` |
| Ondara GitHub Light | light | `omarchy-theme-set ondara-github-light` |
| Ondara Gruvbox | dark | `omarchy-theme-set ondara-gruvbox` |
| Ondara Gruvbox Light | light | `omarchy-theme-set ondara-gruvbox-light` |
| Ondara Hackerman | dark | `omarchy-theme-set ondara-hackerman` |
| Ondara Kanagawa | dark | `omarchy-theme-set ondara-kanagawa` |
| Ondara Kanagawa Lotus | light | `omarchy-theme-set ondara-kanagawa-lotus` |
| Ondara Material Palenight | dark | `omarchy-theme-set ondara-palenight` |
| Ondara Monokai Pro | dark | `omarchy-theme-set ondara-monokai-pro` |
| Ondara Neon | dark | `omarchy-theme-set ondara-neon` |
| Ondara Night Owl | dark | `omarchy-theme-set ondara-night-owl` |
| Ondara Night Shift | dark | `omarchy-theme-set ondara-night-shift` |
| Ondara Nightfox | dark | `omarchy-theme-set ondara-nightfox` |
| Ondara Nord | dark | `omarchy-theme-set ondara-nord` |
| Ondara One Dark | dark | `omarchy-theme-set ondara-one-dark` |
| Ondara One Light | light | `omarchy-theme-set ondara-one-light` |
| Ondara Rosé Pine | light | `omarchy-theme-set ondara-rose-pine` |
| Ondara Solaris Dark | dark | `omarchy-theme-set ondara-solaris-dark` |
| Ondara Solaris Light | light | `omarchy-theme-set ondara-solaris-light` |
| Ondara Solarized Dark | dark | `omarchy-theme-set ondara-solarized-dark` |
| Ondara Solarized Light | light | `omarchy-theme-set ondara-solarized-light` |
| Ondara Sora | dark | `omarchy-theme-set ondara-sora` |
| Ondara Tokyo Night | dark | `omarchy-theme-set ondara-tokyo-night` |
| Ondara Tokyo Night Day | light | `omarchy-theme-set ondara-tokyo-night-day` |
| Ondara White | light | `omarchy-theme-set ondara-white` |

</details>

## More options

```sh
./install.sh nord tokyo-night    # install only these themes
./install.sh --set neon          # install everything, then switch to Ondara Neon
./install.sh --help              # show every option
```

## Update

Get the latest version and run the installer again:

```sh
cd ondara-omarchy
git pull
./install.sh
```

It replaces the Ondara themes it installed before and leaves everything else
alone.

## Uninstall

Switch to a non-Ondara theme first, then run:

```sh
./install.sh --uninstall
```

This removes every `ondara-*` theme the installer added, and nothing else.

## What it does

The installer:

1. Downloads a fixed release of [ondara-themes](https://github.com/tmac2k/ondara-themes)
   and checks its SHA-256 checksum. If the checksum doesn't match, it stops.
2. Writes each theme to `~/.config/omarchy/themes/ondara-<id>/`: its colors
   (`colors.toml`), its wallpapers (`backgrounds/`), and for light themes a
   `light.mode` file.
3. Leaves everything else alone. It never touches Omarchy's own themes, and
   it never overwrites an `ondara-*` folder it didn't create.

It needs `curl`, `tar` and `python3`, which Omarchy already includes.

## License

GPL-2.0-or-later, the same as [Ondara](https://github.com/tmac2k/ondara-gnome).
Palettes adapted from other projects (Catppuccin, Gruvbox, Rosé Pine,
Everforest, Sora, Omarchy) keep their authors' credit in
[ondara-themes](https://github.com/tmac2k/ondara-themes).
