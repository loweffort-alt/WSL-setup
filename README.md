# WSL Setup

My terminal development environment for **WSL2 (Ubuntu 24.04) on Windows 11**:
Alacritty → fish + Starship → Zellij → Neovim (LazyVim), all themed with **Kanagawa Dragon**.

| Tool | Version tested | Config in this repo | Goes to |
|---|---|---|---|
| [Alacritty](https://alacritty.org) (Windows) | – | `alacritty/alacritty.toml` | `%APPDATA%\alacritty\alacritty.toml` |
| [fish](https://fishshell.com) | 3.7 | `fish/` | `~/.config/fish/` |
| [Starship](https://starship.rs) | 1.23 | `starship.toml` | `~/.config/starship.toml` |
| [Zellij](https://zellij.dev) | 0.43 | `zellij/` | `~/.config/zellij/` |
| [Neovim](https://neovim.io) + [LazyVim](https://lazyvim.org) | 0.11 | `nvim/` | `~/.config/nvim/` |

## Install

### 1. Windows side

- Install WSL2 with Ubuntu: `wsl --install -d Ubuntu`
- Install [Alacritty](https://alacritty.org) and a Nerd Font: **FiraCode Nerd Font**.
- Install `win32yank` (Neovim uses it for the Windows clipboard), e.g. with Chocolatey:
  `choco install win32yank`
- Copy `alacritty/alacritty.toml` to `%APPDATA%\alacritty\`. It launches `wsl.exe` in `~`.

### 2. Packages inside Ubuntu

```bash
sudo apt-get update && sudo apt-get upgrade
sudo apt-get install -y fish ripgrep build-essential

# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install neovim starship node

# Zellij (via Rust/cargo)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
cargo install --locked zellij

# fish as default shell
chsh -s /usr/bin/fish
```

Optional, used by some aliases: `brew install fzf bat`.

### 3. Copy the configs

```bash
git clone git@github.com:loweffort-alt/WSL-setup.git ~/WSL-setup
cd ~/WSL-setup
cp -r fish zellij nvim ~/.config/
cp starship.toml ~/.config/
```

### 4. First run

- **fish plugins** (listed in `fish/fish_plugins`: fisher, nvm.fish, plugin-git, bass):
  ```fish
  curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher update
  ```
- **Neovim**: open `nvim` and lazy.nvim installs every plugin; Mason installs the language servers.

## What's inside

### fish (`fish/config.fish`)

- **Windows helpers**
  - `open [path|url]`: open a file, folder or URL with Windows (no argument = current folder).
  - `cpwd`: copy the current path to the Windows clipboard.
  - `cfile <file>`: copy a file's contents to the Windows clipboard.
  - `copy` / `paste`: pipe to / from the Windows clipboard.
- **Navigation**: `desktop`, `downloads`, `diskD`.
- **npm**: `nrd` (run dev), `nrs` (run start), `ni` (install).
- **Edit configs**: `cfish`, `cnvim`, `czellij`; `rfish` reloads fish.
- Git abbreviations (`gst`, `gco`, …) come from `plugin-git`.
- `EDITOR`/`VISUAL` are set to `nvim`.

### Starship (`starship.toml`)

Two-line prompt: user, directory, OS icon, git branch and status, language versions
(Node, Python, Rust, Go, …), command duration and time, then `❯` on the second line.

### Zellij (`zellij/`)

Default layout `work` (tabs `nvim` and `shell`) with the
[zjstatus](https://github.com/dj95/zjstatus) bar. All shortcuts use **Alt**:

| Key | Action |
|---|---|
| `Alt n` | New pane |
| `Alt h` / `Alt l` | Focus pane or tab left/right |
| `Alt p` | Pane mode (`n` new, `d`/`r` split, `x` close, `f` fullscreen, `w` floating) |
| `Alt t` | Tab mode (`n` new, `x` close, `r` rename, `1`–`9` go to tab) |
| `Alt r` | Resize mode (`h/j/k/l` grow, `H/J/K/L` shrink) |
| `Alt m` | Move pane mode |
| `Alt s` | Scroll mode (`s` search, `e` edit scrollback in nvim) |
| `Alt o` | Session mode (`d` detach, `w` session manager) |
| `Alt f` | File picker |
| `Alt g` | Lock / unlock |
| `Alt y` | Cheat sheet with every shortcut |
| `Ctrl a` | tmux-style mode |
| `Alt q` | Quit |

### Neovim (`nvim/`)

Based on LazyVim. Highlights:

- **Theme**: `kanagawa-dragon` with transparent background.
- **Extras**: TypeScript, Angular, Astro, JSON, Markdown, Nix, TOML, Biome, Prettier, ESLint,
  Harpoon, mini.files, Snacks picker, blink.cmp, mini.surround, mini.diff.
- **Plugins**: oil.nvim (`-` opens the parent folder), claude-code.nvim, goto-preview (`gpd`, `gpr`, …),
  smear-cursor, twilight, screenkey (`<leader>uk`), nvim-tmux-navigation (`Ctrl h/j/k/l`), nvim-dap.
- **Fast startup** (~45 ms): most custom plugins load only when you use them.
- **Node.js**: `lua/config/nodejs.lua` uses the system Node (v18+) for plugins, not a project's version.
  `:NodeInfo` shows which one is in use.
- **Spell check**: Markdown, text and git commits only. `spell/en.utf-8.spl` includes Spanish.
- **Clipboard**: `win32yank.exe` on WSL.
- Disabled plugins (avante, CopilotChat, codecompanion, opencode, gemini-cli, obsidian, …)
  are listed in `lua/plugins/disabled.lua`; flip `enabled` to turn one back on.
