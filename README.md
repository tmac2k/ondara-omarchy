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
packaged for Omarchy. Each one is named `ondara-<name>` (shown as
"Ondara Dracula" in the menu), and none shares a name with one of Omarchy's
own themes.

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
omarchy-theme-set ondara-shibuya
```

Each theme comes with its own wallpapers. **Super + Ctrl + Space** steps
through them.

## The themes

Several are built on well-known palettes that Omarchy has its own themes
for, so they go by names of their own: Ondara Fjord is Ondara's take on Nord,
Ondara Shibuya on Tokyo Night, and so on. The full list below says which
palette each one is based on.

A few of them, as they look in Omarchy:

<table>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-shibuya.jpg" alt="Ondara Shibuya"><br>Ondara Shibuya</td>
    <td width="33%" align="center"><img src="docs/images/theme-lavender-dawn.jpg" alt="Ondara Lavender Dawn"><br>Ondara Lavender Dawn</td>
    <td width="33%" align="center"><img src="docs/images/theme-dracula.jpg" alt="Dracula"><br>Ondara Dracula</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-ember.jpg" alt="Ondara Ember"><br>Ondara Ember</td>
    <td width="33%" align="center"><img src="docs/images/theme-ukiyo.jpg" alt="Ondara Ukiyo"><br>Ondara Ukiyo</td>
    <td width="33%" align="center"><img src="docs/images/theme-mossbank-light.jpg" alt="Ondara Mossbank Light"><br>Ondara Mossbank Light</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-nightfox.jpg" alt="Nightfox"><br>Ondara Nightfox</td>
    <td width="33%" align="center"><img src="docs/images/theme-petal.jpg" alt="Ondara Petal"><br>Ondara Petal</td>
    <td width="33%" align="center"><img src="docs/images/theme-fjord.jpg" alt="Ondara Fjord"><br>Ondara Fjord</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-solarized-dark.jpg" alt="Solarized Dark"><br>Ondara Solarized Dark</td>
    <td width="33%" align="center"><img src="docs/images/theme-monokai-pro.jpg" alt="Monokai Pro"><br>Ondara Monokai Pro</td>
    <td width="33%" align="center"><img src="docs/images/theme-mainframe.jpg" alt="Ondara Mainframe"><br>Ondara Mainframe</td>
  </tr>
  <tr>
    <td width="33%" align="center"><img src="docs/images/theme-night-shift.jpg" alt="Night Shift"><br>Ondara Night Shift</td>
    <td width="33%" align="center"><img src="docs/images/theme-neon.jpg" alt="Neon"><br>Ondara Neon</td>
    <td width="33%" align="center"><img src="docs/images/theme-github-dark.jpg" alt="GitHub Dark"><br>Ondara GitHub Dark</td>
  </tr>
</table>

<details>
<summary><b>All 33 themes</b>, with the palette each is based on and its command</summary>

| Theme | Based on | Style | Command |
|---|---|---|---|
| Ondara Ayu Mirage |  | dark | `omarchy-theme-set ondara-ayu-mirage` |
| Ondara Chalk |  | light | `omarchy-theme-set ondara-chalk` |
| Ondara Dark |  | dark | `omarchy-theme-set ondara-dark` |
| Ondara Dracula |  | dark | `omarchy-theme-set ondara-dracula` |
| Ondara Ember | Gruvbox | dark | `omarchy-theme-set ondara-ember` |
| Ondara Ember Light | Gruvbox Light | light | `omarchy-theme-set ondara-ember-light` |
| Ondara Fjord | Nord | dark | `omarchy-theme-set ondara-fjord` |
| Ondara GitHub Dark |  | dark | `omarchy-theme-set ondara-github-dark` |
| Ondara GitHub Light |  | light | `omarchy-theme-set ondara-github-light` |
| Ondara Lavender Dawn | Catppuccin Latte | light | `omarchy-theme-set ondara-lavender-dawn` |
| Ondara Lavender Dusk | Catppuccin Mocha | dark | `omarchy-theme-set ondara-lavender-dusk` |
| Ondara Mainframe | Omarchy's Hackerman | dark | `omarchy-theme-set ondara-mainframe` |
| Ondara Material Palenight |  | dark | `omarchy-theme-set ondara-palenight` |
| Ondara Monokai Pro |  | dark | `omarchy-theme-set ondara-monokai-pro` |
| Ondara Mossbank | Everforest | dark | `omarchy-theme-set ondara-mossbank` |
| Ondara Mossbank Light | Everforest Light | light | `omarchy-theme-set ondara-mossbank-light` |
| Ondara Neon |  | dark | `omarchy-theme-set ondara-neon` |
| Ondara Night Owl |  | dark | `omarchy-theme-set ondara-night-owl` |
| Ondara Night Shift |  | dark | `omarchy-theme-set ondara-night-shift` |
| Ondara Nightfox |  | dark | `omarchy-theme-set ondara-nightfox` |
| Ondara One Dark |  | dark | `omarchy-theme-set ondara-one-dark` |
| Ondara One Light |  | light | `omarchy-theme-set ondara-one-light` |
| Ondara Parchment | Flexoki Light | light | `omarchy-theme-set ondara-parchment` |
| Ondara Petal | Rosé Pine Dawn | light | `omarchy-theme-set ondara-petal` |
| Ondara Shibuya | Tokyo Night | dark | `omarchy-theme-set ondara-shibuya` |
| Ondara Shibuya Day | Tokyo Night Day | light | `omarchy-theme-set ondara-shibuya-day` |
| Ondara Solaris Dark |  | dark | `omarchy-theme-set ondara-solaris-dark` |
| Ondara Solaris Light |  | light | `omarchy-theme-set ondara-solaris-light` |
| Ondara Solarized Dark |  | dark | `omarchy-theme-set ondara-solarized-dark` |
| Ondara Solarized Light |  | light | `omarchy-theme-set ondara-solarized-light` |
| Ondara Sora |  | dark | `omarchy-theme-set ondara-sora` |
| Ondara Ukiyo | Kanagawa | dark | `omarchy-theme-set ondara-ukiyo` |
| Ondara Ukiyo Day | Kanagawa Lotus | light | `omarchy-theme-set ondara-ukiyo-day` |

</details>

## More options

```sh
./install.sh dracula fjord       # install only these themes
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
alone. Themes that were renamed (Ondara Nord is now Ondara Fjord) are replaced
under their new name, and if you were using one, you're moved over to it.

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
2. Writes each theme to `~/.config/omarchy/themes/ondara-<name>/`: its colors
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
