# dotfiles

Portable configuration snapshots from this Mac. Copy tracked files back to their mapped locations to use them.

| Repository path | Machine path |
| --- | --- |
| Root dotfiles such as `.zshrc` and `.tmux.conf` | `~/` |
| `nvim/`, `kitty/`, `fontconfig/`, `neofetch/` | `~/.config/<directory>/` |
| `configs-nvim/` | `~/.config/configs-nvim/` (alternate Neovim configs) |
| `config-root/` | `~/.config/` |

Machine-specific identity, paths and network settings are omitted. In particular, Git identity, Taskwarrior data location, Wireshark settings, credentials, cookies, sessions, histories, caches, plugin installations, generated files and font binaries are not tracked. Keep personal shell aliases and paths in a local file outside this repository.
