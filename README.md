# icon-rounder

Round icons for **every** app, not just the ones your icon theme knows about.

Circular icon themes such as [Tela Circle](https://github.com/vinceliuice/Tela-circle-icon-theme)
look great until you install an app they don't cover. That app keeps its own square,
rectangular or bare-logo icon and your dock stops looking consistent. On a typical desktop
that's about 1 app in 3, and every new niche app adds another one.

`icon-rounder` finds those apps and generates a matching round icon for each of them,
automatically, every time you install something.

![Before and after: icons of apps not covered by the theme, made round](docs/before-after.png)

## How it works

For every visible app (`.desktop` file) whose icon is missing from your current icon theme,
it takes the app's own icon and:

| Original icon | Result |
|---|---|
| already round | resized to the theme's circle diameter |
| square or rounded square | its opaque core is cropped to a circle |
| bare logo (transparent background) | centred on a disc of its own darkened colour |

The result is written to `~/.local/share/icons/<your theme>/scalable*/apps/`, which takes
precedence over the system theme:

- nothing outside your home directory is touched, and no root access is needed;
- icons shipped by the theme, or ones you added by hand, are never overwritten;
- every generated file is marked, so they can all be removed in one go.

A systemd user `.path` unit watches the application directories (system, user and Flatpak)
and re-runs the script whenever an app is installed or updated.

## Requirements

- Linux with a freedesktop icon theme (tested on KDE Plasma 6, CachyOS)
- `python3`, ImageMagick 7 (`magick`), `rsvg-convert` (librsvg)
- systemd (for the automatic mode)

On Arch-based systems: `sudo pacman -S --needed python imagemagick librsvg`

## Install

```sh
git clone https://github.com/jblavisse/icon-rounder.git
cd icon-rounder
./install.sh
```

This installs the script to `~/.local/bin`, enables the watcher and rounds the missing icons
once. Log out and back in (or restart your panel) to see them everywhere.

## Usage

```sh
icon-rounder                   # generate the missing round icons
icon-rounder --preview DIR     # write PNG previews to DIR, install nothing
icon-rounder --redo            # also regenerate icons previously made by icon-rounder
icon-rounder --theme NAME      # target another icon theme (default: current one)
icon-rounder --diameter N      # circle diameter on a 512 px canvas (default: 433, Tela Circle)
```

Logs of the automatic runs: `journalctl --user -u icon-rounder.service`

Try `--preview` first to see what it will produce for your apps.

## Limitations

- Apps whose `.desktop` file points to an image file (`Icon=/path/to/icon.png`) instead of an
  icon name are skipped and listed. [hardcode-fixer](https://github.com/Foggalong/hardcode-fixer)
  can turn those into regular icon names.
- Panels may keep showing the old icon for an app installed during the session until you log
  in again or restart the panel.
- The default diameter matches Tela Circle. For another circular theme, set `--diameter` to its
  circle size on a 512 px canvas (and edit `ExecStart` in the service file accordingly).

## Uninstall

```sh
./uninstall.sh
```

This disables the watcher, removes the script and deletes every icon it generated.

## Related

- [Icon Normalizer](https://github.com/TengJoe/icon-normalizer-plugin): similar idea as a
  GNOME Shell extension (normalises icon size and adds backplates).

## License

MIT

---

### En français

`icon-rounder` donne une icône ronde, à la taille des ronds de ton thème (Tela Circle par
défaut), à toutes les applis que le thème ne couvre pas, et recommence automatiquement à chaque
installation d'appli. Installation : `./install.sh`. Aperçu sans rien installer :
`icon-rounder --preview /tmp/apercu`. Désinstallation : `./uninstall.sh`.
