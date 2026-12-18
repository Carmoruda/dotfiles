 <h1 align="center">
  Carmoruda Dotfiles
</h1>

<div align="center">
  <img alt="GitHub Repo Stars" src="https://img.shields.io/github/stars/carmoruda/dotfiles?logo=riseup&style=for-the-badge&color=f9e2af&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub repo forks" src="https://img.shields.io/github/forks/carmoruda/dotfiles?logo=stackblitz&style=for-the-badge&color=74c7ec&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub repo open issues" src="https://img.shields.io/github/issues/carmoruda/dotfiles?logo=podcast-index&style=for-the-badge&color=eba0ac&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub repo pull requests" src="https://img.shields.io/github/issues-pr/carmoruda/dotfiles?logo=devbox&style=for-the-badge&color=b4befe&logoColor=D9E0EE&labelColor=1e1e2e">
  <img alt="GitHub last commit" src="https://img.shields.io/github/last-commit/carmoruda/dotfiles/main?logo=git&style=for-the-badge&color=a6e3a1&logoColor=D9E0EE&labelColor=1e1e2e">
</div>

<p align="center">
    <img src="./assets/dotfiles.png" alt="Dotfiles thumbnail" width="80%"/>
</p>

This repository contains my personal macOS configuration files, also known as _dotfiles_. My goal for them was to create a development environment that is efficient, minimal and I'm confortable using.

I manage all my configurations with [GNU Stow](https://www.gnu.org/software/stow/). Stow uses symbolic links to kep the files from this repository connected to their expected locations.

## Configuration

| Component             | Software                                                                                                                  |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **Operating System**  | [macOS](https://www.apple.com/macos/)                                                                                     |
| **Package Manager**   | [Homebrew](https://brew.sh/)                                                                                              |
| **Terminal Emulator** | [Ghostty](https://ghostty.org/)                                                                                           |
| **Shell**             | [Fish](https://fishshell.com/) and [Tide](https://github.com/IlanCosman/tide)                                             |
| **Alternative Shell** | [Zsh](https://www.zsh.org/), [Oh My Zsh](https://ohmyz.sh/) and [Powerlevel10k](https://github.com/romkatv/powerlevel10k) |
| **Text Editor**       | [Neovim](https://neovim.io/)                                                                                              |

## Installation

> [!IMPORTANT]
> Remember that these configuration is tailored to my setup and preferences. Review the files before installing them.

There are two ways to install this dotfiles:

1. [Quick install](#quick-installation): Uses the [install.sh](./install.sh) script to automatically set up everything for you.
2. [Manual install](#manual-installation): Guides you through each step of the setup process manually.

### Quick installation

The `install.sh` script automates the setup and asks you before each step, allowing you to choose which apps/components to install. To use it, you need to be running macOS and have git installed.

The script does the following.

1. Installs _homebrew_, _stow_, _ghostty_ and _neovim_ based on your preferences.
2. Checks that _stow_ is working correctly. If any file is in the way of a _stow_ symlink, the script will ask you first before backing it up to `<name>.bak-<date>`. It won't delete files.
3. Sets up your preferred shell (_fish_ or _zsh_) and symlinks its configuration files:
   1. _fish_: Instals the required plugins and theme (_tide_).
   2. _zsh_: Install _oh-my-zsh_ and the required plugins.
4. Links the _ghostty_ configuration files.
5. Links the _neovim_ configuration and syncs the plugins with _lazy.nvim_.

To get started, follow these steps:

1. Clone the repository:
   ```bash
   git clone https://github.com/carmoruda/dotfiles.git ~/dotfiles
   ```
2. _Optional_. If you want to preview the installation process, run:
   ```bash
   ~/dotfiles/install.sh --dry-run
   ```
3. Run the installation script:
   ```bash
   ~/dotfiles/install.sh
   ```

The installation script supports the following arguments to customize the setup process:

| Option            | Effect                                                                                     |
| ----------------- | ------------------------------------------------------------------------------------------ |
| `--dry-run`       | Previews the commands without making any changes.                                          |
| `--yes`           | Answers yes to every confirmation question.                                                |
| `--shell <shell>` | Specifies the shell to configure without prompting. Suported values: `fish`, `zsh`, `none` |

### Manual installation

Make sure you have _homebrew_ and _git_ installed. To get started, follow this steps:

1. Clone the dotfiles into your home directory:
   ```bash
   git clone https://github.com/carmoruda/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```
2. Install _stow_ and make a symlink for the [brew-up](./brew/.local/bin/brew-up) script and the [Brewfile](./brew/.local/etc/Brewfile):
   ```bash
   brew install stow
   stow -v -t ~ --no-folding brew
   ```
   The `--no-folding` flag links `Brewfile` and `brew-up` one by one. Without it, _stow_ will link the whole `~/.local/etc` folder with this repository.
3. Install all of the tools stated in the [Brewfile](brew/.local/etc/Brewfile) using the [brew-up](./brew/.local/bin/brew-up) script. Review the Brefile first, because it lists the apps I normally use.
   ```bash
    ~/.local/bin/brew-up
   ```
4. Prepare your shell (you may choose _fish_ and/or _zsh_):
   1. _fish_. _fish_ and _fisher_ come with the Brewfile so no need to install them again.
      1. If you already have a `~/.config/fish` folder, back it up to avoid conflicts:
         ```bash
         mv ~/.config/fish ~/.config/fish.bak
         ```
      2. Symlink the _fish_ configuration files:
         ```bash
         stow -v -t ~ fish
         ```
      3. Install the plugins from `fish_plugins`, apply the catppuccin-mocha theme and pick configure the _tide_ prompt:
         ```fish
         fish
         fisher update
         fish_config theme save catppuccin-mocha --color-theme=dark
         tide configure
         ```
   2. _zsh_:
      1. If you already have a `~/.zshrc` and/or `~/.p10k.zsh` configuration, back it up to avoid conflicts:
         ```bash
         mv ~/.zshrc ~/.zshrc.bak
         mv ~/.p10k.zsh ~/.p10k.zsh.bak
         ```
      2. Install _oh-my-zsh_:
         ```bash
         sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --keep-zshrc
         ```
      3. Install the _Powerlevel10k_ theme and the custom Zsh plugins:
         ```bash
         git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
         git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
         git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
         git clone https://github.com/zsh-users/zsh-history-substring-search ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-history-substring-search
         git clone --depth=1 https://github.com/marlonrichert/zsh-autocomplete.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autocomplete
         ```
      4. Symlik the _zsh_ configuration files:
         ```bash
         stow -v -t ~ zsh
         ```
      5. Reload to see the changes:
         ```bash
         source ~/.zshrc
         ```
5. Configure the terminal emulator (_ghostty_):
   1. If you already have a `~/.config/ghostty` back it up to avoid conflicts:
      ```bash
      mv ~/.config/ghostty ~/.config/ghostty.bak
      ```
   2. Symlink the _ghostty_ configuration files:
      ```bash
      stow -v -t ~ ghostty
      ```
   3. _Optional_. In case you are using _zsh_ you must change line 11 (`command = /opt/homebrew/bin/fish -l`) in the [config.ghostty](./ghostty/.config/ghostty/config.ghostty) file to:
      ```config
      command = /bin/zsh -l
      ```
6. Text editor (_neovim_):
   1. If you already have a `~/.config/nvim` back it up to avoid conflicts:
      ```bash
      mv ~/.config/nvim ~/.config/nvim.bak
      ```
   2. Symlink the _nvim_ configuration files:
      ```bash
      stow -v -t ~ nvim
      ```
   3. Open _neovim_:
      ```bash
      nvim
      ```
   4. Let _Mason_ install the language tools. It start by itself and you may check the progress with `:Mason`.
7. System information (_fastfetch_):
   1. If you already have a `~/.config/fastfetch` back it up to avoid conflicts:
      ```bash
      mv ~/.config/fastfetch ~/.config/fastfetch.bak
      ```
   2. Symlink the _fastfetch_ configuration files:
      ```bash
      stow -v -t ~ fastfetch
      ```
