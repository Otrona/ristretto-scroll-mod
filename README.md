# ristretto-scroll-mod

A modded [ristretto](https://gitlab.xfce.org/apps/ristretto), the Xfce image viewer, made for
reading tall pictures such as scanned pages and long screenshots: they open at the width of
the window and you scroll down through them.

### What is different

- Pictures open filling the window width (small ones are enlarged up to 300%), and refit when the window is resized.
- The mouse wheel, touchpad, Up/Down and Space scroll the picture.
- Your place in the picture is kept when you resize the window or go fullscreen (F11).

| Key | Action |
|---|---|
| Wheel / touchpad | scroll |
| Up / Down | scroll a little (switch pictures if the whole height is already visible) |
| Space / Shift + Space | scroll down / up half a page |
| Left / Right, Page Up / Page Down | previous / next picture |
| Ctrl + wheel | zoom |

### Install (Ubuntu / Xubuntu)

Made for Xubuntu 26.04.

    git clone https://github.com/Otrona/ristretto-scroll-mod
    cd ristretto-scroll-mod
    bash install.sh

The script installs the build tools, builds the latest version from this repository and installs
it to `/usr/local`, so apt upgrades do not replace it. It also sets ristretto's default zoom to
Smart Zoom. Run it again to update, or if the mod stops working after a big system upgrade.

### Tips

- Pictures still open at 100%: set the default zoom to **Smart Zoom** in the View menu.
- Tall pictures look blurry: turn off **Limit rendering quality** in Preferences.

### Remove the mod

This goes back to the ristretto from your distribution:

    sudo ninja uninstall -C ~/.cache/ristretto-scroll-mod/build

----

The rest of this file is the original ristretto README.

[![License](https://img.shields.io/badge/License-GPL%20v2-blue.svg)](https://gitlab.xfce.org/apps/ristretto/-/blob/master/COPYING)

# ristretto

Ristretto is an image viewer for the [Xfce](https://www.xfce.org/) desktop environment.

The Ristretto Image Viewer is an application that can be used to view
and scroll through images, run a slideshow of images, open images with
other applications like an image-editor or configure an image as the
desktop wallpaper.

----

### Homepage

[Ristretto documentation](https://docs.xfce.org/apps/ristretto/start)

### Changelog

See [NEWS](https://gitlab.xfce.org/apps/ristretto/-/blob/master/NEWS) for details on changes and fixes made in the current release.

### Source Code Repository

[Ristretto source code](https://gitlab.xfce.org/apps/ristretto)

### Download a Release Tarball

[Ristretto archive](https://archive.xfce.org/src/apps/ristretto)
    or
[Ristretto tags](https://gitlab.xfce.org/apps/ristretto/-/tags)

### Installation

From source code repository:

    % cd ristretto
    % meson setup build
    % meson compile -C build
    % meson install -C build

From release tarball:

    % tar xf ristretto-<version>.tar.xz
    % cd ristretto-<version>
    % meson setup build
    % meson compile -C build
    % meson install -C build

From [Flathub](https://flathub.org/apps/details/org.xfce.ristretto):

    % flatpak install flathub org.xfce.ristretto

### Uninstallation

From source code repository or tarball:

    % ninja uninstall -C build

### Reporting Bugs

Visit the [reporting bugs](https://docs.xfce.org/apps/ristretto/bugs) page to view currently open bug reports and instructions on reporting new bugs or submitting bugfixes.

