# Arch Linux Dotfiles

Personal configuration files for an Arch Linux workstation focused on software engineering, systems programming, and terminal-based development.

The environment uses Hyprland, Kitty, Zsh, Tmux, and Neovim, with Git-managed configuration files connected to their system locations through symbolic links.

## Environment

| Component            | Version           |
| -------------------- | ----------------- |
| Operating system     | Arch Linux x86_64 |
| Wayland compositor   | Hyprland 0.57.2   |
| Terminal emulator    | Kitty 0.51.1      |
| Shell                | Zsh 5.9.3         |
| Terminal multiplexer | Tmux 3.8b         |
| Text editor          | Neovim 0.13.0     |
| System information   | Fastfetch 2.73.1  |
| Terminal font        | Iosevka           |
| Editor colorscheme   | Gruber Darker     |

Versions represent the tested workstation configuration rather than strict package requirements.

## Repository structure

```
dotfiles/
├── .gitignore
├── .tmux.conf
├── .zprofile
├── .zshenv
├── .zshrc
├── README.md
├── hypr/
│   └── hyprland.lua
├── kitty/
│   └── kitty.conf
└── nvim/
    ├── init.lua
    ├── lazy-lock.json
    ├── lsp/
    │   └── asm.lua
    └── lua/
        ├── autocmd.lua
        ├── cmp_config.lua
        ├── colorscheme.lua
        ├── config.lua
        ├── font.lua
        ├── format.lua
        ├── fzf.lua
        ├── keymaps.lua
        ├── lsp.lua
        ├── plugin.lua
        └── treesitter.lua
```

## Installation

The following instructions assume an existing Arch Linux installation with a working network connection and a non-root user with sudo privileges.

### System update

```sh
sudo pacman -Syu
```

### Desktop environment

```sh
sudo pacman -S --needed \
    hyprland kitty \
    mesa xorg-xwayland \
    pipewire pipewire-pulse wireplumber \
    wl-clipboard xdg-desktop-portal-hyprland \
    upower \
    firefox-developer-edition
```

### Fonts

```sh
sudo pacman -S --needed \
    ttc-iosevka \
    ttf-iosevkaterm-nerd \
    ttf-jetbrains-mono \
    noto-fonts \
    noto-fonts-emoji
```

### Terminal and shell utilities

```sh
sudo pacman -S --needed \
    git openssh less \
    zsh zsh-autosuggestions \
    tmux neovim fastfetch \
    ripgrep fzf bat lazygit glances \
    wget curl unzip
```

### Development toolchains

```sh
sudo pacman -S --needed \
    base-devel \
    clang llvm lldb \
    cmake ninja \
    go go-tools gopls \
    rust rust-analyzer \
    python python-pip \
    nodejs npm \
    lua-language-server \
    tree-sitter-cli
```

### Formatters

```sh
sudo pacman -S --needed \
    go-tools clang rust \
    ruff stylua prettier
```

## Clone the repository

```sh
git clone --branch arch-linux --single-branch \
    https://github.com/rintcomp/dotfiles.git \
    "$HOME/dotfiles"
```

## External dependencies

### Oh My Zsh

```sh
git clone --depth=1 \
    https://github.com/ohmyzsh/ohmyzsh.git \
    "$HOME/.oh-my-zsh"
```

Zsh autosuggestions are provided by the Arch Linux package rather than a separately cloned plugin.

### Tmux Plugin Manager

```sh
git clone --depth=1 \
    https://github.com/tmux-plugins/tpm.git \
    "$HOME/.tmux/plugins/tpm"
```

The Neovim plugin manager, Lazy.nvim, is bootstrapped automatically by the Neovim configuration.

## Configuration management

The repository acts as the single source of truth for configuration files.

| Repository path     | System path                   |
| ------------------- | ----------------------------- |
| `.zshrc`            | `~/.zshrc`                    |
| `.zshenv`           | `~/.zshenv`                   |
| `.zprofile`         | `~/.zprofile`                 |
| `.tmux.conf`        | `~/.tmux.conf`                |
| `kitty/kitty.conf`  | `~/.config/kitty/kitty.conf`  |
| `hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` |
| `nvim/`             | `~/.config/nvim`              |

Back up any existing configuration files before creating symbolic links.

```sh
mkdir -p "$HOME/.config/kitty"
mkdir -p "$HOME/.config/hypr"

ln -s "$HOME/dotfiles/.zshrc" "$HOME/.zshrc"
ln -s "$HOME/dotfiles/.zshenv" "$HOME/.zshenv"
ln -s "$HOME/dotfiles/.zprofile" "$HOME/.zprofile"
ln -s "$HOME/dotfiles/.tmux.conf" "$HOME/.tmux.conf"

ln -s "$HOME/dotfiles/kitty/kitty.conf" \
    "$HOME/.config/kitty/kitty.conf"

ln -s "$HOME/dotfiles/hypr/hyprland.lua" \
    "$HOME/.config/hypr/hyprland.lua"

ln -s "$HOME/dotfiles/nvim" "$HOME/.config/nvim"
```

These commands assume the destination paths do not already exist.

### Default shell

```sh
chsh -s /usr/bin/zsh
```

Log out and log back in to apply the change.

## Hyprland

The desktop environment uses a Lua-based Hyprland configuration.

Start Hyprland from a TTY:

```sh
start-hyprland
```

### Display configuration

The current configuration targets a Samsung C27R50x monitor:

- Output: `HDMI-A-2`
- Physical resolution: 1920 × 1080
- Refresh rate: 60 Hz
- Default scale: 0.75
- Alternative scale: 1.0

Monitor identifiers and display settings may need to be adjusted on other machines.

### Keyboard configuration

- English (US) and Ukrainian layouts
- Caps Lock layout switching
- Custom keyboard repeat rate and delay

### Keybindings

| Shortcut              | Action                         |
| --------------------- | ------------------------------ |
| Super + Q             | Open terminal                  |
| Super + B             | Open Firefox Developer Edition |
| Super + C             | Close active window            |
| Super + V             | Toggle floating window         |
| Super + M             | Exit Hyprland                  |
| Super + 1–9           | Switch workspace               |
| Super + Shift + Arrow | Swap windows                   |
| Super + F11           | Set display scale to 1.0       |
| Super + F12           | Set display scale to 0.75      |

Reload the configuration:

```sh
hyprctl reload
hyprctl configerrors
```

## Kitty

The terminal configuration provides:

- Native Wayland support
- Iosevka font
- 11-point font size
- Black and gray color palette
- Block cursor
- Custom text navigation and deletion shortcuts

Reload the configuration with `Ctrl + Shift + F5`.

## Zsh

The shell environment uses Oh My Zsh with Git integration and autosuggestions.

Neovim is configured as the default editor.

### Aliases

| Alias | Command or purpose                     |
| ----- | -------------------------------------- |
| `s`   | Reload Zsh configuration               |
| `ea`  | Detailed directory listing             |
| `mg`  | Glances system monitoring              |
| `m`   | Clean and rebuild a Make project       |
| `lg`  | Lazygit                                |
| `bp`  | Interactive file selection and preview |
| `v`   | Neovim                                 |
| `wai` | Current username                       |
| `c`   | Clear terminal                         |

Optional integrations for Go, Rust, NVM, and rbenv are loaded when their dependencies are available.

## Tmux

Tmux uses a minimal monochrome configuration with Wayland clipboard integration.

- Prefix: `Ctrl + D`
- Mouse support
- True-color terminal support
- Zsh as the default shell
- Session persistence through Tmux Resurrect and Tmux Continuum

Start a session:

```sh
tmux new-session -s main
```

Install configured plugins using `Prefix + I`.

### Keybindings

| Shortcut                     | Action               |
| ---------------------------- | -------------------- |
| Prefix + `\|`                | Horizontal split     |
| Prefix + `-`                 | Vertical split       |
| Prefix + Alt + Arrow         | Navigate panes       |
| Prefix + Alt + Shift + Arrow | Resize panes         |
| Prefix + R (lowercase r)     | Reload configuration |
| Prefix + D (lowercase d)     | Detach session       |

## Neovim

Neovim is configured as a modular development environment without a preconfigured editor distribution.

### Plugins

| Plugin               | Purpose                         |
| -------------------- | ------------------------------- |
| lazy.nvim            | Plugin management               |
| nvim-lspconfig       | Language server configurations  |
| mason.nvim           | External tool management        |
| mason-lspconfig.nvim | Mason and LSP integration       |
| nvim-treesitter      | Syntax parsing and highlighting |
| nvim-cmp             | Autocompletion                  |
| LuaSnip              | Snippet expansion               |
| conform.nvim         | Code formatting                 |
| fzf-lua              | Fuzzy search and navigation     |
| gruber-darker.nvim   | Colorscheme                     |
| translate.nvim       | Text translation                |

### Language servers

System-managed language servers:

| Language | Server              |
| -------- | ------------------- |
| Go       | gopls               |
| C / C++  | clangd              |
| Rust     | rust-analyzer       |
| Lua      | lua-language-server |

Mason-managed language servers:

| Language                | Server                |
| ----------------------- | --------------------- |
| Python                  | pyright               |
| JavaScript / TypeScript | ts_ls                 |
| JavaScript linting      | eslint                |
| HTML                    | html                  |
| CSS                     | cssls                 |
| Tailwind CSS            | tailwindcss           |
| JSON                    | jsonls                |
| YAML                    | yamlls                |
| Shell                   | bashls                |
| Markdown                | marksman              |
| TOML                    | taplo                 |
| Dockerfile              | dockerls              |
| Emmet                   | emmet_language_server |

The assembly language server configuration is retained separately and requires additional setup before use.

### Formatters

| Language                    | Formatter         |
| --------------------------- | ----------------- |
| Go                          | goimports / gofmt |
| C / C++                     | clang-format      |
| Rust                        | rustfmt           |
| Python                      | Ruff              |
| Lua                         | StyLua            |
| Web and configuration files | Prettier          |

Formatting is managed through Conform.nvim, with format-on-save and LSP fallback.

### Keybindings

The leader key is Space.

| Shortcut     | Action               |
| ------------ | -------------------- |
| Leader + w   | Save                 |
| Leader + q   | Quit                 |
| Leader + e   | File explorer        |
| Leader + ff  | Find files           |
| Leader + fg  | Live grep            |
| Leader + p   | Plugin manager       |
| Leader + fm  | Format buffer        |
| Leader + rn  | Rename symbol        |
| Leader + ca  | Code actions         |
| Leader + d   | Show diagnostics     |
| gd           | Go to definition     |
| gD           | Go to declaration    |
| gr           | Find references      |
| gi           | Go to implementation |
| K            | Hover documentation  |
| Ctrl + Space | Trigger completion   |
| jk           | Exit insert mode     |

### First launch

```sh
nvim
```

Allow Lazy.nvim to bootstrap and install the configured plugins.

Useful maintenance commands:

```vim
:Lazy
:Lazy restore
:Mason
:checkhealth vim.lsp
:checkhealth mason
:checkhealth nvim-treesitter
:checkhealth conform
:checkhealth lazy
```

The plugin lockfile is tracked in Git to preserve plugin revisions.

## Maintenance

Update system packages:

```sh
sudo pacman -Syu
```

Update Neovim plugins intentionally:

```vim
:Lazy update
```

Review and commit changes to `nvim/lazy-lock.json` after verifying plugin compatibility.

Review configuration changes:

```sh
cd ~/dotfiles
git status
git diff
```

Commit and push:

```sh
git add <changed-files>
git commit -m "Update configuration"
git push origin arch-linux
```

## Branches

| Branch       | Platform                             |
| ------------ | ------------------------------------ |
| `main`       | Original macOS configuration         |
| `arch-linux` | Arch Linux workstation configuration |

Platform-specific configurations are maintained independently.

## Validation status

The configuration has been tested on an existing Arch Linux x86_64 workstation.

Verified components include:

- Hyprland desktop session
- Kitty terminal and font configuration
- Zsh login shell and autosuggestions
- Tmux sessions, pane management, and clipboard integration
- Neovim startup and plugin management
- Go LSP, completion, diagnostics, navigation, and formatting
- Tree-sitter parsing and highlighting for Go
- Formatter executable availability
- Configuration symbolic links

A complete installation on a separate clean system and functional testing of every configured language server remain outside the current validation scope.

## Scope

This repository manages user-level configuration files. It does not manage disk partitioning, bootloader installation, system networking, hardware drivers, credentials, SSH private keys, or machine-specific secrets.
