 <h1 align="center">
  Carmoruda Dotfiles
</h1>

<p align="center">
  My personal collection of dotfiles for macOS, built around a clean, functional, and customizable development environment.
</p>

<p align="center">
  Powered by Neovim, Ghostty and GNU Stow.
</p>

<div align="center">
  <img alt="GitHub Repo Stars" src="https://img.shields.io/github/stars/carmoruda/dotfiles?logo=riseup&style=for-the-badge&color=f9e2af&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub repo forks" src="https://img.shields.io/github/forks/carmoruda/dotfiles?logo=stackblitz&style=for-the-badge&color=74c7ec&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub repo open issues" src="https://img.shields.io/github/issues/carmoruda/dotfiles?logo=podcast-index&style=for-the-badge&color=eba0ac&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub repo pull requests" src="https://img.shields.io/github/issues-pr/carmoruda/dotfiles?logo=devbox&style=for-the-badge&color=b4befe&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub last commit" src="https://img.shields.io/github/last-commit/carmoruda/dotfiles/main?logo=git&style=for-the-badge&color=a6e3a1&logoColor=D9E0EE&labelColor=1e1e2e">
</div>

## Overview

This repository contains my personal macOS configuration files, also known as _dotfiles_.

The goal is to create a development environment that is efficient, minimal, and comfortable to use, while keeping the configurations organized, reproducible, and easy to maintain.

All configurations are managed with [GNU Stow](https://www.gnu.org/software/stow/), which uses symbolic links to keep the files in this repository connected to their expected locations in the home directory.

## Configuration

| Component             | Software                                                                                                                  |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **Operating System**  | [macOS](https://www.apple.com/macos/)                                                                                     |
| **Package Manager**   | [Homebrew](https://brew.sh/)                                                                                              |
| **Terminal Emulator** | [Ghostty](https://ghostty.org/)                                                                                           |
| **Shell**             | [Zsh](https://www.zsh.org/), [Oh My Zsh](https://ohmyz.sh/) and [Powerlevel10k](https://github.com/romkatv/powerlevel10k) |
| **Text Editor**       | [Neovim](https://neovim.io/)                                                                                              |

## Installation

> [!IMPORTANT]
> These configurations are tailored to my personal setup. Review the files before installing them, and back up any existing configurations to avoid conflicts.

Make sure you have [Homebrew](https://brew.sh/) and [Git](https://git-scm.com/) installed.

1. Clone the dotfiles into your home directory:
   ```bash
   git clone https://github.com/carmoruda/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```
2. Install the tools with the [Brewfile](brew/.local/etc/Brewfile). Review it first, because it lists my personal applications and fonts too:
   ```bash
   brew bundle --file ~/dotfiles/brew/.local/etc/Brewfile
   ```
   This installs Neovim (0.11 or newer is required), Stow, Ghostty, Lazygit, `pygments` and the other tools. A C compiler and `make` are also needed (Xcode Command Line Tools: `xcode-select --install`). Neovim plugins use them to build `telescope-fzf-native` and LuaSnip's `jsregexp`. Node is used by `markdown-preview`, `pygments` by the Oh My Zsh `colorize` plugin, and Lazygit by the `<leader>gl` Neovim keymap.
3. Install [Oh My Zsh](https://ohmyz.sh/) without replacing the `.zshrc` from this repository:
   ```bash
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --keep-zshrc
   ```
4. Install the Powerlevel10k theme and the custom Zsh plugins:
   ```bash
   git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
   git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
   git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
   git clone https://github.com/zsh-users/zsh-history-substring-search ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-history-substring-search
   git clone --depth=1 https://github.com/marlonrichert/zsh-autocomplete.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autocomplete
   ```
5. Back up any existing `~/.zshrc` and `~/.p10k.zsh`, because Stow cannot replace real files:
   ```bash
   mv ~/.zshrc ~/.zshrc.bak
   mv ~/.p10k.zsh ~/.p10k.zsh.bak
   ```
6. Use GNU Stow to link the configurations to their expected locations.
   1. First, perform a dry run to check for conflicts:
      ```bash
      stow -n -v -t ~ nvim ghostty zsh fastfetch
      stow -n -v -t ~ --no-folding brew
      ```
   2. If there are no conflicts, create the links:
      ```bash
      stow -v -t ~ nvim ghostty zsh fastfetch
      stow -v -t ~ --no-folding brew
      ```

   `brew` uses `--no-folding` so Stow links `Brewfile` and `brew-up` one by one. Without it, Stow can link the whole `~/.local/etc` folder into this repository.

   The configurations will now be accessible through their usual paths (`~/.config/` for Neovim and Ghostty, `~/.zshrc` and `~/.p10k.zsh` for Zsh, `~/.local/` for the Homebrew files), while the actual files remain in `~/dotfiles/`.

7. Open a new terminal to load the Zsh configuration. This also puts `~/.local/bin` on your `PATH`, so the `brew-up` command works (see [Homebrew](#homebrew)).
8. Open Neovim. [lazy.nvim](https://github.com/folke/lazy.nvim) installs the plugins on first start, and Mason installs the language servers, formatters and linters.

## Homebrew

The `brew` package links two files:

| File       | Link                    | Purpose                                                        |
| ---------- | ----------------------- | -------------------------------------------------------------- |
| `Brewfile` | `~/.local/etc/Brewfile` | The list of taps, casks and formulae, grouped into sections.   |
| `brew-up`  | `~/.local/bin/brew-up`  | Installs, upgrades and cleans up the packages in the Brewfile. |

Use these files through their links in `~/.local`, not through the `~/dotfiles` folder. `brew-up` reads `~/.local/etc/Brewfile`. Both links point into `~/dotfiles/brew/`, so editing `~/.local/etc/Brewfile` changes the file in the repository, ready to commit. Only the first install (step 2 above) uses the path in `~/dotfiles`, because the links do not exist before Stow runs.

`brew-up` becomes available once Stow has linked it into `~/.local/bin` and you open a new terminal. `.zshrc` adds that folder to your `PATH`. If the command is not found, check that `~/.local/bin/brew-up` exists and is executable (`chmod +x ~/dotfiles/brew/.local/bin/brew-up`).

```bash
brew-up           # install, upgrade and clean up; previews what is not in the Brewfile
brew-up --prune   # also uninstall everything that is not in the Brewfile
```

The script asks for your password once at the start, because some casks need `sudo`.

> [!WARNING]
> `brew-up --prune` uninstalls every package that is **not** listed in the Brewfile. Check the preview from `brew-up` first.

## Neovim Language Tools

[Mason](https://github.com/mason-org/mason.nvim) installs the language servers, formatters and linters listed in `plugins/lsp/mason.lua`. Mason builds some of them with other tools, so install the ones you need first, or those packages fail to install. The Brewfile already includes Node.js, Python, Java, .NET and `tfenv`, so step 2 of the installation covers them.

| Needed tool                           | Used by                                                                                                                                               | Install                                                                   |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| `git`, `curl`, `unzip`, `tar`, `gzip` | Mason itself                                                                                                                                          | Included with macOS and the Xcode tools                                   |
| Node.js and `npm`                     | `bashls`, `dockerls`, `docker_compose_language_service`, `yamlls`, `html`, `cssls`, `jsonls`, `vtsls`, `eslint`, `ansiblels`, `prettier`, `stylelint` | In the Brewfile: `node`                                                   |
| Python 3 and `pip`                    | `basedpyright`, `ruff`, `clang-format`, `ansible-lint`                                                                                                | In the Brewfile: `python@3.15`                                            |
| Java runtime                          | `google-java-format`                                                                                                                                  | In the Brewfile: `openjdk`                                                |
| .NET SDK                              | `csharp_ls`, `csharpier`                                                                                                                              | In the Brewfile: `dotnet`                                                 |
| Terraform                             | `terraform_fmt` (formatting on save)                                                                                                                  | In the Brewfile: `tfenv`, then `tfenv install latest && tfenv use latest` |

The other tools (`stylua`, `shfmt`, `shellcheck`, `hadolint`, `tflint`, `clangd`, `lua_ls`, `terraformls`) are single programs and need nothing extra.

A few linters only run in some cases:

- `ansible-lint` runs only on files Neovim detects as `yaml.ansible`, for example in a `playbooks/` folder.
- `stylelint` needs a stylelint config file in the project, or it reports an error.

Run `:Mason` to see what is installed and `:checkhealth mason` to see which requirements are missing.

## Repository Structure

Each application is organized as an independent Stow package.

```bash
dotfiles/
├── .gitignore
├── brew/
│   └── .local/
│       ├── bin/
│       │   └── brew-up
│       └── etc/
│           └── Brewfile
├── ghostty/
│   └── .config/
│       └── ghostty/
│           ├── config.ghostty
│           └── shaders/
│               └── space.glsl
├── nvim/
│   └── .config/
│       └── nvim/
│           ├── init.lua
│           ├── lazy-lock.json
│           └── lua/
│               └── carmorud/
│                   ├── core/
│                   │   ├── init.lua
│                   │   ├── keymaps.lua
│                   │   └── options.lua
│                   ├── lazy.lua
│                   └── plugins/
│                       ├── alpha.lua
│                       ├── auto-session.lua
│                       ├── autopairs.lua
│                       ├── colorscheme.lua
│                       ├── comment.lua
│                       ├── formatting.lua
│                       ├── gitsigns.lua
│                       ├── indent-blankline.lua
│                       ├── init.lua
│                       ├── lazygit.lua
│                       ├── linting.lua
│                       ├── lsp/
│                       │   ├── lsp.lua
│                       │   └── mason.lua
│                       ├── lualine.lua
│                       ├── markdown-preview.lua
│                       ├── markview.lua
│                       ├── nvim-cmp.lua
│                       ├── nvim-tree.lua
│                       ├── substitute.lua
│                       ├── surround.lua
│                       ├── telescope.lua
│                       ├── todo-comments.lua
│                       ├── treesitter.lua
│                       ├── trouble.lua
│                       ├── vim-maximizer.lua
│                       └── which-key.lua
├── zsh/
│   ├── .p10k.zsh
│   └── .zshrc
└── README.md
```
