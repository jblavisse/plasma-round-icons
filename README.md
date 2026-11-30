# plasma-round-icons

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Round icons for every app on KDE Plasma, not only the ones your circular icon theme covers.

Circular icon themes such as [Tela Circle](https://github.com/vinceliuice/Tela-circle-icon-theme)
look great until you install an app they don't know. That app keeps its own square,
rectangular or bare-logo icon, and your dock stops looking consistent. On a typical desktop
that is about one app in three, and every new niche app adds another one.

`plasma-round-icons` finds those apps and generates a matching round icon for each of them.
A systemd user unit runs it again every time an app is installed or updated, so the dock stays
consistent without any manual work.

![Icons of apps not covered by the theme, before and after](docs/before-after.png)

## Table of Contents

- [Install](#install)
- [Usage](#usage)
- [How it works](#how-it-works)
- [Limitations](#limitations)
- [Related projects](#related-projects)
- [Maintainers](#maintainers)
- [Contributing](#contributing)
- [License](#license)

## Install

### Dependencies

- KDE Plasma 6 with a circular icon theme (tested with Tela Circle on CachyOS)
- `python3`, ImageMagick 7 (`magick`), `rsvg-convert` (librsvg)
- systemd, for the automatic mode

On Arch-based systems:

```sh
sudo pacman -S --needed python imagemagick librsvg
```

### Installing

```sh
git clone https://github.com/jblavisse/plasma-round-icons.git
cd plasma-round-icons
./install.sh
```

This installs the command to `~/.local/bin`, enables the systemd user unit and rounds the
missing icons once. No root access is needed. Log out and back in to see the new icons
everywhere.

To remove it, along with every icon it generated:

```sh
./uninstall.sh
```

## Usage

The systemd unit handles new apps on its own. You can also run the command by hand.

### CLI

```
plasma-round-icons                  generate the missing round icons
plasma-round-icons --preview DIR    write PNG previews to DIR, install nothing
plasma-round-icons --redo           also regenerate the icons it made before
plasma-round-icons --theme NAME     target a given icon theme (default: current theme)
plasma-round-icons --diameter N     circle diameter on a 512 px canvas (default: 433, Tela Circle)
```

Run `plasma-round-icons --preview /tmp/preview` first to see what it will produce for your apps.

Logs of the automatic runs:

```sh
journalctl --user -u plasma-round-icons.service
```

## How it works

For every visible app (`.desktop` file in the system, user and Flatpak directories) whose icon
is missing from the current icon theme, it takes the app's own icon and:

| Original icon | Result |
|---|---|
| already round | resized to the theme's circle diameter |
| square or rounded square | its opaque core is cropped to a circle |
| bare logo (transparent background) | centred on a disc of its own darkened colour |

The result is written to `~/.local/share/icons/<theme>/scalable*/apps/`, which takes precedence
over the system theme. Icons shipped by the theme, or ones you added by hand, are never
overwritten. Every generated file is marked, which is how `--redo` and `uninstall.sh` find them.

A systemd `.path` unit watches the application directories and starts the `.service` unit
whenever a `.desktop` file is added or changed.

## Limitations

- Apps whose `.desktop` file points to an image file (`Icon=/path/to/icon.png`) instead of an
  icon name are skipped and listed in the output.
- The panel may keep the old icon of an app installed during the session until you log in again.
- The default diameter matches Tela Circle. For another circular theme, pass its circle size on a
  512 px canvas with `--diameter`, and add it to `ExecStart` in the service file.
- It only relies on freedesktop standards, so it may work on other desktops, but it is only
  tested on KDE Plasma.

## Related projects

- [hardcode-fixer](https://github.com/Foggalong/hardcode-fixer): turns hardcoded icon paths into
  icon names, which lets this tool handle those apps too.
- [Icon Normalizer](https://github.com/TengJoe/icon-normalizer-plugin): a similar idea as a
  GNOME Shell extension.

## Maintainers

[@jblavisse](https://github.com/jblavisse)

## Contributing

Issues and pull requests are welcome. If an icon comes out wrong, please open an issue with the
app name and the output of `plasma-round-icons --preview`.

## License

[MIT](LICENSE) © jblavisse
