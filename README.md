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

| Component             | Software                              |
| --------------------- | ------------------------------------- |
| **Operating System**  | [macOS](https://www.apple.com/macos/) |
| **Package Manager**   | [Homebrew](https://brew.sh/)          |
| **Terminal Emulator** | [Ghostty](https://ghostty.org/)       |
| **Text Editor**       | [Neovim](https://neovim.io/)          |

## Installation

> [!IMPORTANT]
> These configurations are tailored to my personal setup. Review the files before installing them, and back up any existing configurations to avoid conflicts.

Make sure you have [Homebrew](https://brew.sh/) and [Git](https://git-scm.com/) installed.

1. Install the required tools (Neovim 0.11 or newer is required):
   ```bash
   brew install neovim stow tree-sitter-cli ripgrep node jesseduffield/lazygit/lazygit
   brew install --cask ghostty
   ```
   A C compiler and `make` are also needed (Xcode Command Line Tools: `xcode-select --install`). Neovim plugins use them to build `telescope-fzf-native` and LuaSnip's `jsregexp`. Node is used by `markdown-preview`.
2. Clone the dotfiles into your home directory:
   ```bash
   git clone https://github.com/carmoruda/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```
3. Use GNU Stow to link the configurations to their expected locations.
   1. First, perform a dry run to check for conflicts:
      ```bash
      stow -n -v -t ~ nvim ghostty
      ```
   2. If there are no conflicts, create the links:
      ```bash
      stow -v -t ~ nvim ghostty
      ```

   The configurations will now be accessible through their usual paths in `~/.config/`, while the actual files remain in `~/dotfiles/`.

4. Open Neovim. [lazy.nvim](https://github.com/folke/lazy.nvim) installs the plugins on first start.

## Repository Structure

Each application is organized as an independent Stow package.

```bash
dotfiles/
├── .gitignore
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
│                       ├── colorscheme.lua
│                       ├── indent-blankline.lua
│                       ├── init.lua
│                       ├── lualine.lua
│                       ├── markdown-preview.lua
│                       ├── markview.lua
│                       ├── nvim-cmp.lua
│                       ├── nvim-tree.lua
│                       ├── telescope.lua
│                       ├── treesitter.lua
│                       ├── vim-maximizer.lua
│                       └── which-key.lua
└── README.md
```
