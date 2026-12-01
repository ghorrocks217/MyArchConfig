# MyArchConfig

My personal Arch Linux desktop configuration, built around Hyprland and a collection of Wayland-friendly applications.

## Components

- **Hyprland**: Window manager and keybindings.
- **Waybar**: Status bar.
- **Kitty**: Terminal emulator.
- **Fish**: Interactive shell.
- **CAVA**: Audio visualizer.
- **Hyprpaper**: Wallpaper management.
- **Hyprlauncher**: Application launcher.
- **Hyprtoolkit**: Hyprland-native toolkit configuration.
- **Luciole**: Primary file manager.
- **SwayNC**: Notification center.
- **Matugen**: Generates coordinated colors from a wallpaper.

## Installation

These instructions assume a fresh Arch Linux installation.

### 1. Update Arch Linux

```bash
sudo pacman -Syu
```

### 2. Install official packages

```bash
sudo pacman -S --needed \
  base-devel git \
  hyprland hyprpaper hyprlauncher hyprtoolkit \
  waybar kitty fish cava \
  swaync matugen \
  networkmanager network-manager-applet \
  pipewire pipewire-pulse wireplumber \
  pavucontrol playerctl \
  xdg-utils xdg-user-dirs \
  xdg-desktop-portal xdg-desktop-portal-hyprland \
  polkit hyprpolkitagent \
  ttf-jetbrains-mono-nerd \
  noto-fonts noto-fonts-emoji \
  bibata-cursor-theme \
  brightnessctl
```

Enable NetworkManager:

```bash
sudo systemctl enable --now NetworkManager
```

### 3. Install an AUR helper

This guide uses `yay`.

```bash
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
cd ..
```

### 4. Install additional applications

```bash
yay -S --needed librewolf-bin spotify-launcher discord luciole-git
```

Luciole is the file manager used by this configuration. Dolphin is not required.

### 5. Clone this repository

```bash
git clone https://github.com/ghorrocks217/MyArchConfig.git
cd MyArchConfig
```

### 6. Back up existing configurations

```bash
mkdir -p ~/.config

for dir in hypr kitty waybar swaync matugen luciole cava; do
    if [ -e "$HOME/.config/$dir" ] || [ -L "$HOME/.config/$dir" ]; then
        mv "$HOME/.config/$dir" "$HOME/.config/$dir.backup"
    fi
done
```

### 7. Install the configurations

Run this from the repository directory:

```bash
cp -r hypr kitty waybar swaync matugen luciole cava ~/.config/
```

To make changes in the repository apply directly to your configuration, use symlinks instead of copying. For example:

```bash
ln -s "$PWD/cava" "$HOME/.config/cava"
```

### 8. Set Luciole as the default file manager

Find Luciole's desktop entry:

```bash
find /usr/share/applications ~/.local/share/applications \
  -maxdepth 1 -type f -iname '*luciole*.desktop' -print
```

Set the returned desktop-entry filename as the default:

```bash
xdg-mime default luciole.desktop inode/directory
```

Replace `luciole.desktop` with the actual filename if it differs.

Verify:

```bash
xdg-mime query default inode/directory
```

Test it:

```bash
xdg-open "$HOME/Downloads"
```

### 9. Configure wallpaper paths

The Hyprpaper configuration currently references:

- `/home/micro/Pictures/left.png`
- `/home/micro/Pictures/right.png`

Edit these paths to match your wallpaper files:

```bash
nano ~/.config/hypr/hyprpaper.conf
```

### 10. Configure monitors

Find your monitor names and supported modes:

```bash
hyprctl monitors
```

Edit the monitor declarations in:

```bash
nano ~/.config/hypr/hyprland.lua
```

## Starting Hyprland

Log in through a display manager and select Hyprland, or start it from a TTY:

```bash
Hyprland
```

## Keybindings

| Shortcut | Action |
|---|---|
| `Super + Q` | Open Kitty |
| `Super + C` | Close active window |
| `Super + M` | Exit Hyprland |
| `Super + E` | Open Luciole |
| `Super + V` | Toggle floating |
| `Super + R` | Open Hyprlauncher |
| `Super + P` | Toggle pseudo tiling |
| `Super + J` | Toggle split |
| `Super + B` | Open LibreWolf |
| `Super + S` | Open Spotify |
| `Super + F` | Open Luciole |
| `Super + Alt + D` | Open Discord |
| `Super + N` | Open notification center |
| `Super + Shift + D` | Clear notifications |
| `Super + D` | Toggle do-not-disturb |
| `Super + Arrow keys` | Focus a window |
| `Super + 1..0` | Switch workspace |
| `Super + Shift + 1..0` | Move window to workspace |

Some bindings depend on the corresponding application being installed.

## CAVA

CAVA is installed as part of the base application setup.

Configuration location:

```text
~/.config/cava/config
```

Launch it in a terminal:

```bash
cava
```

If managed through a symlink, edit `cava/config` inside this repository.

## Matugen

Generate theme colors from an image:

```bash
matugen image ~/Pictures/wallpaper.png
```

The templates generate colors for Hyprland, Luciole, Waybar, SwayNC, and Hyprtoolkit.

## Maintenance

Reload Hyprland:

```bash
hyprctl reload
```

Restart Waybar:

```bash
pkill waybar
waybar &
```

Restart SwayNC:

```bash
pkill swaync
swaync &
```

Check application availability:

```bash
command -v luciole
command -v waybar
command -v cava
command -v matugen
```

## Notes

- Back up existing configurations before installing.
- Update wallpaper paths and monitor settings before starting Hyprland.
- Install applications referenced by the keybindings.
- Luciole is the configured file manager. This setup does not depend on Dolphin.
- Some settings may need adjustment for other systems.

## License

No license is currently specified. Unless a license is added, standard copyright restrictions apply.
