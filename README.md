<h1 align="center">Ondara themes for Omarchy</h1>

<p align="center">
  <b>34 hand-tuned themes, wallpapers included, for <a href="https://omarchy.org">Omarchy</a>. Install one from its URL, or all of them with one command.</b>
</p>

<p align="center">
  <img src="docs/images/hero.jpg" alt="The Neon theme" width="100%">
  <br>
  <sub>Shown: <b>Ondara Neon</b>, the default theme · <code>omarchy theme set ondara-neon</code></sub>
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

### One theme, from its URL

Every theme has its own repo, so Omarchy can install it straight from a URL,
with nothing to download first:

```sh
omarchy theme install https://github.com/tmac2k/omarchy-ondara-shibuya-theme
```

That installs the theme and switches to it. Each theme's URL is
`https://github.com/tmac2k/omarchy-ondara-<name>-theme`:

```sh
omarchy theme install https://github.com/tmac2k/omarchy-ondara-ayu-mirage-theme        # Ondara Ayu Mirage (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-chalk-theme             # Ondara Chalk (light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-dark-theme              # Ondara Dark (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-dracula-theme           # Ondara Dracula (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-ember-theme             # Ondara Ember (dark, based on Gruvbox)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-ember-light-theme       # Ondara Ember Light (light, based on Gruvbox Light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-fjord-theme             # Ondara Fjord (dark, based on Nord)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-github-dark-theme       # Ondara GitHub Dark (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-github-light-theme      # Ondara GitHub Light (light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-haze-theme              # Ondara Haze (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-lavender-dawn-theme     # Ondara Lavender Dawn (light, based on Catppuccin Latte)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-lavender-dusk-theme     # Ondara Lavender Dusk (dark, based on Catppuccin Mocha)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-mainframe-theme         # Ondara Mainframe (dark, based on Omarchy's Hackerman)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-palenight-theme         # Ondara Material Palenight (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-monokai-pro-theme       # Ondara Monokai Pro (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-mossbank-theme          # Ondara Mossbank (dark, based on Everforest)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-mossbank-light-theme    # Ondara Mossbank Light (light, based on Everforest Light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-neon-theme              # Ondara Neon (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-night-owl-theme         # Ondara Night Owl (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-night-shift-theme       # Ondara Night Shift (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-nightfox-theme          # Ondara Nightfox (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-one-dark-theme          # Ondara One Dark (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-one-light-theme         # Ondara One Light (light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-parchment-theme         # Ondara Parchment (light, based on Flexoki Light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-petal-theme             # Ondara Petal (light, based on Rosé Pine Dawn)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-shibuya-theme           # Ondara Shibuya (dark, based on Tokyo Night)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-shibuya-day-theme       # Ondara Shibuya Day (light, based on Tokyo Night Day)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-solaris-dark-theme      # Ondara Solaris Dark (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-solaris-light-theme     # Ondara Solaris Light (light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-solarized-dark-theme    # Ondara Solarized Dark (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-solarized-light-theme   # Ondara Solarized Light (light)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-sora-theme              # Ondara Sora (dark)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-ukiyo-theme             # Ondara Ukiyo (dark, based on Kanagawa)
omarchy theme install https://github.com/tmac2k/omarchy-ondara-ukiyo-day-theme         # Ondara Ukiyo Day (light, based on Kanagawa Lotus)
```

`omarchy theme update` keeps themes installed this way up to date.

### All 34 at once

On your Omarchy machine, open a terminal and run:

```sh
git clone https://github.com/tmac2k/ondara-omarchy.git
cd ondara-omarchy
./install.sh
```

That's it. All 34 themes are now in Omarchy's theme menu.

<details>
<summary>Or without cloning, in one line</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/tmac2k/ondara-omarchy/main/install.sh | bash
```

</details>

## Use a theme

Open Omarchy's theme menu with **Super + Ctrl + Shift + Space** and pick
any theme starting with **Ondara**.

Or switch from a terminal with `omarchy theme set`, followed by the theme's
name:

```sh
omarchy theme set ondara-shibuya
```

Every Ondara theme's name is `ondara-` followed by the theme, in lowercase
with dashes. The name shown in the menu works too, in quotes:
`omarchy theme set "Ondara Shibuya"`. To see every theme you have installed,
run `omarchy theme list`.

Each theme comes with its own wallpapers. **Super + Ctrl + Space** steps
through them.

### The command for every theme

Once a theme is installed, copy its line and run it to switch to it:

```sh
omarchy theme set ondara-ayu-mirage        # Ondara Ayu Mirage (dark)
omarchy theme set ondara-chalk             # Ondara Chalk (light)
omarchy theme set ondara-dark              # Ondara Dark (dark)
omarchy theme set ondara-dracula           # Ondara Dracula (dark)
omarchy theme set ondara-ember             # Ondara Ember (dark, based on Gruvbox)
omarchy theme set ondara-ember-light       # Ondara Ember Light (light, based on Gruvbox Light)
omarchy theme set ondara-fjord             # Ondara Fjord (dark, based on Nord)
omarchy theme set ondara-github-dark       # Ondara GitHub Dark (dark)
omarchy theme set ondara-github-light      # Ondara GitHub Light (light)
omarchy theme set ondara-haze              # Ondara Haze (dark)
omarchy theme set ondara-lavender-dawn     # Ondara Lavender Dawn (light, based on Catppuccin Latte)
omarchy theme set ondara-lavender-dusk     # Ondara Lavender Dusk (dark, based on Catppuccin Mocha)
omarchy theme set ondara-mainframe         # Ondara Mainframe (dark, based on Omarchy's Hackerman)
omarchy theme set ondara-palenight         # Ondara Material Palenight (dark)
omarchy theme set ondara-monokai-pro       # Ondara Monokai Pro (dark)
omarchy theme set ondara-mossbank          # Ondara Mossbank (dark, based on Everforest)
omarchy theme set ondara-mossbank-light    # Ondara Mossbank Light (light, based on Everforest Light)
omarchy theme set ondara-neon              # Ondara Neon (dark)
omarchy theme set ondara-night-owl         # Ondara Night Owl (dark)
omarchy theme set ondara-night-shift       # Ondara Night Shift (dark)
omarchy theme set ondara-nightfox          # Ondara Nightfox (dark)
omarchy theme set ondara-one-dark          # Ondara One Dark (dark)
omarchy theme set ondara-one-light         # Ondara One Light (light)
omarchy theme set ondara-parchment         # Ondara Parchment (light, based on Flexoki Light)
omarchy theme set ondara-petal             # Ondara Petal (light, based on Rosé Pine Dawn)
omarchy theme set ondara-shibuya           # Ondara Shibuya (dark, based on Tokyo Night)
omarchy theme set ondara-shibuya-day       # Ondara Shibuya Day (light, based on Tokyo Night Day)
omarchy theme set ondara-solaris-dark      # Ondara Solaris Dark (dark)
omarchy theme set ondara-solaris-light     # Ondara Solaris Light (light)
omarchy theme set ondara-solarized-dark    # Ondara Solarized Dark (dark)
omarchy theme set ondara-solarized-light   # Ondara Solarized Light (light)
omarchy theme set ondara-sora              # Ondara Sora (dark)
omarchy theme set ondara-ukiyo             # Ondara Ukiyo (dark, based on Kanagawa)
omarchy theme set ondara-ukiyo-day         # Ondara Ukiyo Day (light, based on Kanagawa Lotus)
```

<sub>On an older Omarchy without the `omarchy` command, use
`omarchy-theme-set` instead, e.g. `omarchy-theme-set ondara-shibuya`.</sub>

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
<summary><b>All 34 themes</b>, with the palette each is based on and its command</summary>

| Theme | Based on | Style | Command |
|---|---|---|---|
| Ondara Ayu Mirage |  | dark | `omarchy theme set ondara-ayu-mirage` |
| Ondara Chalk |  | light | `omarchy theme set ondara-chalk` |
| Ondara Dark |  | dark | `omarchy theme set ondara-dark` |
| Ondara Dracula |  | dark | `omarchy theme set ondara-dracula` |
| Ondara Ember | Gruvbox | dark | `omarchy theme set ondara-ember` |
| Ondara Ember Light | Gruvbox Light | light | `omarchy theme set ondara-ember-light` |
| Ondara Fjord | Nord | dark | `omarchy theme set ondara-fjord` |
| Ondara GitHub Dark |  | dark | `omarchy theme set ondara-github-dark` |
| Ondara GitHub Light |  | light | `omarchy theme set ondara-github-light` |
| Ondara Haze |  | dark | `omarchy theme set ondara-haze` |
| Ondara Lavender Dawn | Catppuccin Latte | light | `omarchy theme set ondara-lavender-dawn` |
| Ondara Lavender Dusk | Catppuccin Mocha | dark | `omarchy theme set ondara-lavender-dusk` |
| Ondara Mainframe | Omarchy's Hackerman | dark | `omarchy theme set ondara-mainframe` |
| Ondara Material Palenight |  | dark | `omarchy theme set ondara-palenight` |
| Ondara Monokai Pro |  | dark | `omarchy theme set ondara-monokai-pro` |
| Ondara Mossbank | Everforest | dark | `omarchy theme set ondara-mossbank` |
| Ondara Mossbank Light | Everforest Light | light | `omarchy theme set ondara-mossbank-light` |
| Ondara Neon |  | dark | `omarchy theme set ondara-neon` |
| Ondara Night Owl |  | dark | `omarchy theme set ondara-night-owl` |
| Ondara Night Shift |  | dark | `omarchy theme set ondara-night-shift` |
| Ondara Nightfox |  | dark | `omarchy theme set ondara-nightfox` |
| Ondara One Dark |  | dark | `omarchy theme set ondara-one-dark` |
| Ondara One Light |  | light | `omarchy theme set ondara-one-light` |
| Ondara Parchment | Flexoki Light | light | `omarchy theme set ondara-parchment` |
| Ondara Petal | Rosé Pine Dawn | light | `omarchy theme set ondara-petal` |
| Ondara Shibuya | Tokyo Night | dark | `omarchy theme set ondara-shibuya` |
| Ondara Shibuya Day | Tokyo Night Day | light | `omarchy theme set ondara-shibuya-day` |
| Ondara Solaris Dark |  | dark | `omarchy theme set ondara-solaris-dark` |
| Ondara Solaris Light |  | light | `omarchy theme set ondara-solaris-light` |
| Ondara Solarized Dark |  | dark | `omarchy theme set ondara-solarized-dark` |
| Ondara Solarized Light |  | light | `omarchy theme set ondara-solarized-light` |
| Ondara Sora |  | dark | `omarchy theme set ondara-sora` |
| Ondara Ukiyo | Kanagawa | dark | `omarchy theme set ondara-ukiyo` |
| Ondara Ukiyo Day | Kanagawa Lotus | light | `omarchy theme set ondara-ukiyo-day` |

</details>

## More options

```sh
./install.sh dracula fjord       # install only these themes
./install.sh --set neon          # install everything, then switch to Ondara Neon
./install.sh --help              # show every option
```

## Your own themes and wallpapers

Keep themes, or extra wallpapers for an Ondara theme, in a git repository of
your own laid out like
[ondara-custom-themes](https://github.com/tmac2k/ondara-custom-themes), and
give the installer its URL:

```sh
./install.sh --custom git@github.com:you/your-themes.git
```

It's cloned with your own git credentials, so the repository can be private.
From it the installer takes only colors, `light.mode` and images:

- A theme with `extends` (for example `"extends": "haze"`) adds its wallpapers
  to that Ondara theme, in `~/.config/omarchy/backgrounds/ondara-haze/`, where
  Omarchy shows them beside the theme's own.
- Any other theme, and each Omarchy theme the collection lists, gets its own
  folder in `~/.config/omarchy/themes/`. A theme you already have under the
  same name is left as it is.

The URL is remembered, so every later `./install.sh` syncs the collection too:
new entries are added, changed ones updated, and ones you've taken out of it
removed. Only what the collection added is ever removed, never your own
wallpapers or themes. To remove everything it added and forget the URL:

```sh
./install.sh --no-custom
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

This removes every `ondara-*` theme the installer added, and whatever a
custom collection added, and nothing else.

## What it does

The installer:

1. Downloads a fixed release of [ondara-themes](https://github.com/tmac2k/ondara-themes)
   and checks its SHA-256 checksum. If the checksum doesn't match, it stops.
2. Writes each theme to `~/.config/omarchy/themes/ondara-<name>/`: its colors
   (`colors.toml`), its wallpapers (`backgrounds/`), and for light themes a
   `light.mode` file.
3. Leaves everything else alone. It never touches Omarchy's own themes, and
   it never overwrites an `ondara-*` folder it didn't create.

It needs `curl`, `tar` and `python3`, which Omarchy already includes, and
`git` for a custom collection.

## License

GPL-2.0-or-later, the same as [Ondara](https://github.com/tmac2k/ondara-gnome).
Palettes adapted from other projects (Catppuccin, Gruvbox, Rosé Pine,
Everforest, Sora, Omarchy) keep their authors' credit in
[ondara-themes](https://github.com/tmac2k/ondara-themes).
