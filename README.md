# Advay's Dotfiles

[![ci](https://github.com/advaypakhale/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/advaypakhale/dotfiles/actions/workflows/ci.yml)

Personal configurations for Neovim, tmux, Bash, Fish, Git, Hyprland, and supporting desktop tools.

## Quickstart

Requires `mise` 2026.12 or newer (`aur:` packages, `state = "unchanged"`, and existing systemd user units).

```sh
curl https://mise.run | sh
mise trust
mise bootstrap             # shared profile: bash, fish, git, mise, nvim, tmux
mise -E laptop bootstrap   # Arch/CachyOS laptop: packages, desktop configs, scripts, system files
```

Both commands are idempotent. Re-run after pulling changes.
`mise bootstrap` links the shared dotfiles from `[dotfiles]`, clones `tpm`, and installs the tools pinned in `mise/.config/mise/config.toml` and `nvim/.config/nvim/mise.toml`.
An unmanaged `~/.bashrc` or `~/.config/fish/config.fish` is moved to `*.pre-dotfiles` before linking.

Machine-local shell config goes in `~/.config/shell/local.sh` (untracked).

## Profiles

- `mise.toml` (shared): links `bash`, `fish`, `git`, `mise`, `nvim`, and `tmux`; clones `tpm`; installs pinned mise toolchains. Runs without root.
- `mise.laptop.toml` (`-E laptop`): installs Arch/CachyOS packages (`pacman:` and `aur:displaylink`), links desktop configs (`alacritty`, `fuzzel`, `hypr`, `mako`, `waybar`, `wlogout`, `xournalpp`), desktop scripts in `~/.local/bin`, and the wallpaper at `~/Pictures/wallpapers/ubuntu-waves.jpg`, installs `/etc` and systemd files for `greetd`, `faillock`, and `trackpoint`, and builds `xournalpp-two-margins` from `advaypakhale/xournalpp` (`two-margins`).

Directory entries use `mode = "symlink-each"` so applications can write sibling state files without dirtying this repository.

## Neovim

Installed by `mise bootstrap` (nightly channel, via mise), along with `ripgrep`, `fd`, `gh`, `lazygit`, and `uv`.

Neovim's own toolchain (node for Mason's npm servers, python for its pypi venvs, and the tree-sitter CLI for parsers) is pinned separately in `nvim/.config/nvim/mise.toml`.
`lua/tools.lua` puts it on Neovim's PATH alone.
A login shell never sees it, so the pinned python 3.12 cannot shadow the system 3.10 that ROS Humble is built against.
Inside Neovim it takes precedence, `:terminal` included.

The tree-sitter CLI is built from source with rust pinned alongside it because prebuilt binaries >= 0.26.1 require glibc 2.39.
The `tools` task sets `BINDGEN_EXTRA_CLANG_ARGS` so `rquickjs-sys` can find `stdbool.h` during that build.

1. Start Neovim with `nvim`. Packages and LSPs download on first start.
2. Reopen and check `:Mason` and `:checkhealth vim.pack` for errors.

## TrackPoint (ThinkPad)

`mise.laptop.toml` installs `trackpoint/trackpoint-tune.sh`, `trackpoint/trackpoint-tune.service`, and `trackpoint/trackpoint-sleep-hook` via `[bootstrap.files]`, enables the service, and sets pointer acceleration through `gsettings`.
Edit values in `trackpoint/trackpoint-tune.sh` or `mise.laptop.toml`, then re-run `mise -E laptop bootstrap`.

## tmux

Plugins are managed by [tpm](https://github.com/tmux-plugins/tpm), cloned by `[bootstrap.repos]` into `~/.config/tmux/plugins/tpm`.
Start tmux and press `prefix + I` to install the remaining plugins (`prefix + U` to update them).

The status bar is sourced by `tmux.conf` from the shared light/dark state (see [Theme switching](#theme-switching-lightdark)).
`tokyonight_night.tmux` is copied from [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim) (`extras/tmux/`).
`basic_light.tmux` matches the Alacritty and Neovim themes of the same name.

## Theme switching (light/dark)

The `theme` script (linked in `~/.local/bin` by the laptop profile) flips Alacritty, Neovim, tmux, and GNOME/GTK between dark and light via `~/.config/theme/mode`.

- **Dark**: TokyoNight Night.
- **Light**: `basic_light` (black on white with dark saturated primaries).

```sh
theme          # toggle dark <-> light
theme light    # force light
theme dark     # force dark
theme status   # print current mode
```

Run `theme dark` once to create `~/.config/theme/`.
Alacritty repaints via `live_config_reload`, Neovim watches the state file, tmux is re-sourced and redrawn by the script, and GTK/libadwaita apps follow `org.gnome.desktop.interface color-scheme`.
To swap the light theme, edit the `[light]` entries in `bin/.local/bin/theme` and `schemes.light` in `nvim/.config/nvim/lua/theme.lua`.

## Fish

`fish/.config/fish/config.fish` sets the same environment and aliases as the bash config and activates mise.
On CachyOS it also sources `/usr/share/cachyos-fish-config/cachyos-config.fish`.

## Xournal++

`mise.laptop.toml` clones `advaypakhale/xournalpp` (`two-margins` branch) to `~/projects/xournalpp`, builds and installs `xournalpp-two-margins` from `packaging/arch/PKGBUILD`, and links `~/.config/xournalpp`.

## Acknowledgements

- Neovim configuration adapted from [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) and [kickstart-modular.nvim](https://github.com/dam9000/kickstart-modular.nvim).
