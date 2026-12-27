# AGENTS.md

User environment for any machine, including ones not administered: no root,
one code path. `mise bootstrap` (shared) or `mise -E laptop bootstrap`.

- Scope test: on a machine I don't administer, is my environment broken
  without it? Yes → belongs here. Root setup for homelab machines belongs
  in the homelab ansible repo, which calls this one and is never called
  by it.
- Arch/CachyOS laptop setup lives in `mise.laptop.toml` (`[bootstrap.packages]`,
  `[bootstrap.files]`, `[bootstrap.services]`, `[dotfiles]`, and
  `xournalpp-two-margins`), applied with `mise -E laptop bootstrap`.
- Prerequisites (git, curl, a compiler) are the machine's job.
- Tools are pinned in `mise/.config/mise/config.toml` + `mise.lock`; nvim
  stays on nightly. Neovim's own toolchain (node, python, and a source-built
  tree-sitter CLI) is pinned in `nvim/.config/nvim/mise.toml` instead, so it
  stays off the login PATH.
- Setup is declarative in `mise.toml` and `mise.laptop.toml`; scripts under
  `scripts/` are task bodies, never invoked directly in docs.
- Dotfile directories only contain files I author; mutable app state stays
  untracked (`mode = "symlink-each"`).
- Load the `no-crap-docs` skill before writing docs, comments, or commits.
  Conventional Commits, no attribution footers. Subject only, unless the
  change needs a why the subject can't carry.
- Before writing a script, a CSS workaround or any other custom code,
  check the tool's documented options, its man pages and well-known
  configs for a native way. Use the native way when one exists. When none
  does, say so and say which part is custom. This check is the agent's
  job, not the reviewer's.

## Desktop look (hypr, waybar, fuzzel, mako)

- The look is current GNOME with Blur my Shell's style on every surface
  that floats over windows: bar, launcher, notifications, menus, OSDs and
  the lock screen. That includes surfaces GNOME and Blur my Shell do not
  style themselves.
- Take a value from a named source when one covers it. GNOME Shell
  (`gnome-shell-sass`, `js/ui`) gives layout and structure. Current
  libadwaita gives window and text values. Blur my Shell gives the
  surface style. Where no source covers a case, design it from those
  values. Read the latest release tag, not a version file on the main
  branch. Copy a reference's structure as well as its numbers.
- Windows: 15px radius, 1px white outline at 7%, black shadow at 15%
  focused and 3% unfocused (libadwaita).
- Blurred popups: `#1e1e21` at 50%, white border at 6% (10% for dialogs),
  18px radius, white text at 90% (Blur my Shell). Dim text is white at 55%
  (libadwaita).
- Blur: size 8, 2 passes, brightness 0.6, which matches Blur my Shell's
  radius 30. The bar is transparent over it.
- Bar: 32px, Adwaita Sans 11pt bold, white hover at 17% (GNOME Shell).
- Gaps: 5 inner, 10 outer (Omarchy 3).
- Configs that start from a tool's stock file keep its structure,
  comments and defaults. Change only the lines a feature needs.
- Do not add comments of your own to config files or scripts.
- Render and screenshot a change before calling it done.
- Hyprland window rules full-match the class regex.
