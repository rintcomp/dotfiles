cat > ~/dotfiles/README.md <<'EOF'
# Arch Linux Dotfiles

Personal configuration files for an Arch Linux workstation.

## Components

| Component | Configuration | Target |
|-----------|---------------|--------|
| Hyprland | `hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` |
| Kitty | `kitty/kitty.conf` | `~/.config/kitty/kitty.conf` |

## Dependencies

- Hyprland
- Kitty
- Iosevka (`ttc-iosevka`)

## Configuration management

Configuration files are maintained in this repository and
connected to their system locations through symbolic links.

## Branches

- `main` — original macOS configuration.
- `arch-linux` — Arch Linux configuration.
EOF
