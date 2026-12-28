# no-mouse-no-cry

<p align="center">
  <img src="assets/banner.png" alt="A computer mouse caught in a mousetrap" width="720">
</p>

> Everything's gonna be alright.

My setup for using a Mac with just the keyboard, without a mouse.

| Tool | What it does here |
| --- | --- |
| [Karabiner-Elements](https://karabiner-elements.pqrs.org) | Remaps keys and controls the cursor from the keyboard |
| [Rectangle](https://rectangleapp.com) | Moves and resizes windows |
| [Homerow](https://www.homerow.app) | Lets me click anything on screen by typing its label |
| [HocusFocus](https://apps.apple.com/app/id6751274524) | Focuses the window under the cursor |
| [Vial](https://get.vial.today) | Edits the keymap on my Elytra keyboard |

## Shortcuts

### Mouse mode

This setup uses `F18` as the mouse mode key. If your keyboard has no `F18`, pick a key you rarely use (for example, `Right ⌥`) and map it to `F18` in Karabiner-Elements > Simple Modifications.

Hold `F18`, then press:

| Key | Action |
| --- | --- |
| `W` `A` `S` `D` | Move the cursor |
| `R` / `F` | Scroll up / down |
| `-` / `=` | Left / right click |
| `1` / `2` | Jump to the top-left / top-right quarter of the current monitor |
| `3` / `4` | Jump to the bottom-left / bottom-right quarter of the current monitor |

### Monitors, desktops, and windows

| Shortcut | Action | Handled by |
| --- | --- | --- |
| `⌃1` `⌃2` `⌃3` | Move the cursor to monitor 1, 2, or 3 | Karabiner |
| `⌥1` / `⌥3` | Switch to the desktop on the left / right | macOS |
| `⌥2` | Open Mission Control | macOS |
| `⌥⌘←` / `⌥⌘→` | Send the window to the previous / next monitor | Rectangle |
| `⌃⌥⌘←` / `⌃⌥⌘→` | Snap the window to the left / right half | Rectangle |
| `⌃⌥⌘↑` / `⌃⌥⌘↓` | Snap the window to the first / last third | Rectangle |
| `⌘↩` | Maximize the window | Rectangle |
| `⇧⌘⌫` | Activate Homerow | Homerow |

### Remapped keys

| Key | Becomes | Used for |
| --- | --- | --- |
| `Caps Lock` | `F19` | Switching to the next input source (set in macOS) |
| `Right ⌘` | `⌫` | A Backspace key within thumb reach on the built-in keyboard |

## Set up a new Mac

1. Clone this repo anywhere you like.
2. Install the apps with `brew bundle`. HocusFocus is not in the Brewfile, so install it from the Mac App Store.
3. Open each app once and grant the permissions it asks for.
4. Run `./install.sh`. It backs up the current settings to `~/.no-mouse-no-cry-backup` first.
5. In System Settings > Keyboard > Keyboard Shortcuts > Input Sources, change the shortcut for "Select next source in Input menu" by pressing `Caps Lock`. macOS records it as `F19`.
6. In System Settings > Keyboard > Keyboard Shortcuts > Mission Control, set "Mission Control" to `⌥2`, "Move left a space" to `⌥1`, and "Move right a space" to `⌥3`.
7. Check that `⌃1` `⌃2` `⌃3` go to the right monitors. The numbering depends on how that Mac orders its monitors.

## Save changes

| What changed | What to do |
| --- | --- |
| Karabiner, Rectangle, Homerow, HocusFocus | Run `./export.sh` |
| Elytra keymap | In Vial, use File > Save current layout to overwrite `keyboard/elytra.vil` |

`karabiner/mouse-mode.js` is a copy for reading only, and `./export.sh` refreshes it. To change mouse mode, edit the rule in Karabiner.

## Elytra keyboard

The keymap lives on the keyboard itself, so it works on any Mac without setup. `keyboard/elytra.vil` is a backup in case I reset the keyboard or set up a second one. To restore it, use File > Load saved layout in Vial.

Two keys matter for the shortcuts above:

| Elytra key | Sends | Used for |
| --- | --- | --- |
| Top-right key, where Backspace usually is | `F18` | Mouse mode while held |
| Right space bar | `⌫` | `⇧⌘⌫` to activate Homerow |
