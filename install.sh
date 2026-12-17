#!/usr/bin/env bash

################################################################################
# DOTFILES SETUP
# Usage: ./install.sh [--yes] [--dry-run] [--shell fish|zsh|none] [--help]
#
#   --yes        Answer "yes" to every question.
#   --dry-run    Print what would run and change nothing.
#   --shell X    Pick the shell setup without asking (fish, zsh or none).
#
# Steps:
#   1. Homebrew   Install Homebrew, then stow, Ghostty and Neovim if wanted.
#   2. Stow       Check that GNU Stow works.
#   3. Shell      Set up Fish or Zsh and link its configuration.
#   4. Ghostty    Link the Ghostty configuration.
#   5. Neovim     Link the Neovim configuration and sync the plugins.
#
# Existing files that block a link are moved to <name>.bak-<timestamp>,
# after you confirm. Nothing is deleted.
################################################################################

# Bash Options
set -eu
set -o pipefail

# ------------------------------------------------------------------------------
# SETTINGS
#   * dotfiles: The folder of the dotfiles. Stow reads the packages from here.
#   * stamp: Current date and time. It names the backups.
#   * assume_yes: If the flag --yes is used it's set to 1 and every question will
#       be answered with yes.
#   * dry_run: If the flag --dry-run is used it's set to 1 and the script only
#       prints what it would do, it doesn't execute any command.
#   * shell_coice: The shell picked (fish, zsh or none).
#   * next_steps(): List of notes to print at the end (i.e. "Run tide configure").
# ------------------------------------------------------------------------------

dotfiles="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
stamp="$(date +%Y%m%d-%H%M%S)"
assume_yes=0
dry_run=0
shell_choice=""
next_steps=()

# ------------------------------------------------------------------------------
# FUNCTIONS
# ------------------------------------------------------------------------------

function log { printf '\n\033[1m==> %s\033[0m\n' "$*"; }
function info { printf '    %s\n' "$*"; }
function warn { printf '\033[33m!!  %s\033[0m\n' "$*" >&2; }
function die {
    printf '\033[31mxx  %s\033[0m\n' "$*" >&2
    exit 1
}

# Run a command, or only print it with --dry-run
function run {
    if [[ "${dry_run}" -eq 1 ]]; then
        printf '    [dry-run] %s\n' "$*"
    else
        "$@"
    fi
}

# Ask a yes/no question. Usage: ask "Question?" [y|n]
function ask {
    local question="$1"
    local default="${2:-y}"
    local hint reply

    if [[ "${default}" == "y" ]]; then hint="[Y/n]"; else hint="[y/N]"; fi

    if [[ "${assume_yes}" -eq 1 ]]; then
        info "${question} ${hint} y (--yes)"
        return 0
    fi

    # Without a terminal, use the default answer
    if [[ ! -t 0 ]]; then
        [[ "${default}" == "y" ]]
        return
    fi

    read -r -p "    ${question} ${hint} " reply || reply=""
    reply="${reply:-${default}}"
    [[ "${reply}" =~ ^[Yy] ]]
}

# Put Homebrew on the PATH of this script
function load_brew {
    local candidate
    for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [[ -x "${candidate}" ]]; then
            eval "$("${candidate}" shellenv)"
            return 0
        fi
    done
    command -v brew >/dev/null 2>&1
}

# Install a Homebrew formula or cask if it is missing
# Usage: brew_install <formula|cask> <name>
function brew_install {
    local kind="$1"
    local name="$2"
    local flag="--formula"
    [[ "${kind}" == "cask" ]] && flag="--cask"

    if command -v brew >/dev/null 2>&1 && brew list "${flag}" "${name}" >/dev/null 2>&1; then
        info "${name} is already installed"
        return 0
    fi

    if [[ "${kind}" == "cask" ]]; then
        run brew install --cask "${name}"
    else
        run brew install "${name}"
    fi
}

# Link a package into the home folder with Stow.
# If files exist, they are backed up.
# Usage: link_package <package> [stow flags...]
function link_package {
    local package="$1"
    shift
    local stow_args=(-d "${dotfiles}" -t "${HOME}" "$@")
    local output conflicts path

    [[ -d "${dotfiles}/${package}" ]] || die "Package '${package}' not found in ${dotfiles}"

    # Continue only if stow is installed
    if command -v stow >/dev/null 2>&1; then
        if ! output="$(stow -n -v "${stow_args[@]}" "${package}" 2>&1)"; then
            # Stow words a conflict in two ways, depending on its version
            conflicts="$(printf '%s\n' "${output}" | sed -n \
                -e 's/.*existing target [^:]*: //p' \
                -e 's/.*over existing target \(.*\) since .*/\1/p')"

            if [[ -z "${conflicts}" ]]; then
                printf '%s\n' "${output}" >&2
                die "Stow cannot link '${package}'"
            fi

            warn "These files are in the way of '${package}':"
            while IFS= read -r path; do info "${HOME}/${path}"; done <<<"${conflicts}"

            if ask "Move them to <name>.bak-${stamp}?"; then
                while IFS= read -r path; do
                    run mv "${HOME}/${path}" "${HOME}/${path}.bak-${stamp}"
                done <<<"${conflicts}"
            else
                warn "Skipped '${package}'"
                return 1
            fi
        fi
    fi

    run stow -v "${stow_args[@]}" "${package}"
}

# ------------------------------------------------------------------------------
# STEPS
# ------------------------------------------------------------------------------

# 1. Homebrew
function step_homebrew {
    log "1. Homebrew"

    if load_brew; then
        info "Homebrew is installed: $(command -v brew)"
    elif ask "Homebrew is not installed. Install it?"; then
        if [[ "${dry_run}" -eq 1 ]]; then
            info "[dry-run] install Homebrew from https://brew.sh"
        else
            NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
            load_brew || die "Homebrew was installed but 'brew' was not found"
        fi
    else
        die "Homebrew is needed for the next steps"
    fi

    ask "Install GNU Stow (needed to link the dotfiles)?" && brew_install formula stow
    ask "Install Ghostty?" && brew_install cask ghostty
    ask "Install Neovim?" && brew_install formula neovim

    if ask "Run brew-up (installs everything in the Brewfile)?" n; then
        command -v stow >/dev/null 2>&1 || [[ "${dry_run}" -eq 1 ]] || die "brew-up needs Stow first"
        link_package brew --no-folding || die "Could not link the brew package"
        run "${HOME}/.local/bin/brew-up"
    fi
}

# 2. GNU Stow
function step_stow {
    log "2. GNU Stow"

    if command -v stow >/dev/null 2>&1; then
        info "Stow is available: $(command -v stow)"
    elif [[ "${dry_run}" -eq 1 ]]; then
        info "[dry-run] Stow is not installed yet"
    else
        die "Stow is not installed. Run: brew install stow"
    fi

    info "Dotfiles folder: ${dotfiles}"
    info "Home folder:     ${HOME}"
}

# 3a. Fish
function setup_fish {
    brew_install formula fish
    brew_install formula fisher
    link_package fish || return 0

    if ask "Install the fish plugins and the Catppuccin theme?"; then
        run fish -c 'fisher update'
        if [[ "${dry_run}" -eq 1 ]]; then
            info "[dry-run] fish_config theme save catppuccin-mocha --color-theme=dark"
        else
            # "save" asks before it overwrites the current colours, so answer yes
            printf 'y\n' | fish -c 'fish_config theme save catppuccin-mocha --color-theme=dark'
        fi
    fi

    next_steps+=("Run 'tide configure' in fish to choose your prompt.")
}

# 3b. Zsh
function setup_zsh {
    local custom="${ZSH_CUSTOM:-${HOME}/.oh-my-zsh/custom}"
    local repo name target

    if [[ ! -d "${HOME}/.oh-my-zsh" ]]; then
        if [[ "${dry_run}" -eq 1 ]]; then
            info "[dry-run] install Oh My Zsh (keeping the repository .zshrc)"
        else
            RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
                sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --keep-zshrc
        fi
    else
        info "Oh My Zsh is already installed"
    fi

    # Theme and plugins that Oh My Zsh does not ship
    for repo in \
        "themes/powerlevel10k|https://github.com/romkatv/powerlevel10k.git" \
        "plugins/zsh-autosuggestions|https://github.com/zsh-users/zsh-autosuggestions.git" \
        "plugins/zsh-syntax-highlighting|https://github.com/zsh-users/zsh-syntax-highlighting.git" \
        "plugins/zsh-history-substring-search|https://github.com/zsh-users/zsh-history-substring-search.git" \
        "plugins/zsh-autocomplete|https://github.com/marlonrichert/zsh-autocomplete.git"; do
        name="${repo%%|*}"
        target="${custom}/${name}"
        if [[ -d "${target}" ]]; then
            info "${name} is already installed"
        else
            run git clone --depth=1 "${repo#*|}" "${target}"
        fi
    done

    link_package zsh || return 0

    next_steps+=("The Ghostty config starts fish ('command = ...' in config.ghostty). Change it to /bin/zsh -l to open zsh.")
}

# 3. Choose the shell
function step_shell {
    log "3. Shell"

    if [[ -z "${shell_choice}" ]]; then
        if [[ "${assume_yes}" -eq 1 || ! -t 0 ]]; then
            shell_choice="fish"
        else
            read -r -p "    Which shell? [f]ish, [z]sh or [n]one: " shell_choice || shell_choice="none"
        fi
    fi

    case "${shell_choice}" in
    f | fish | F) setup_fish ;;
    z | zsh | Z) setup_zsh ;;
    n | none | N | "") info "Skipped the shell setup" ;;
    *) die "Unknown shell '${shell_choice}'. Use fish, zsh or none." ;;
    esac
}

# 4. Ghostty
function step_ghostty {
    log "4. Ghostty"
    if ask "Link the Ghostty configuration?"; then
        link_package ghostty || true
    fi
}

# 5. Neovim
function step_nvim {
    log "5. Neovim"
    if ask "Link the Neovim configuration?"; then
        if link_package nvim; then
            if ask "Sync the Neovim plugins now (lazy.nvim)?"; then
                if command -v nvim >/dev/null 2>&1 || [[ "${dry_run}" -eq 1 ]]; then
                    run nvim --headless "+Lazy! sync" +qa
                    next_steps+=("Open Neovim once so Mason can install the language servers.")
                else
                    warn "Neovim is not installed. Install it, then run: nvim --headless '+Lazy! sync' +qa"
                fi
            fi
        fi
    fi
}

# ------------------------------------------------------------------------------
# MAIN
# ------------------------------------------------------------------------------

function usage {
    sed -n '4,19p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

# Parse Options
while [[ $# -gt 0 ]]; do
    case "$1" in
    --yes | -y) assume_yes=1 ;;
    --dry-run | -n) dry_run=1 ;;
    --shell)
        [[ $# -ge 2 ]] || die "--shell needs a value (fish, zsh or none)"
        shell_choice="$2"
        shift
        ;;
    --help | -h)
        usage
        exit 0
        ;;
    *) die "Unknown option: $1 (try --help)" ;;
    esac
    shift
done

[[ "$(uname -s)" == "Darwin" ]] || die "This script supports macOS only"
[[ -d "${dotfiles}/nvim" ]] || die "Run this script from the dotfiles repository"

[[ "${dry_run}" -eq 1 ]] && warn "Dry run: nothing will change"

step_homebrew
step_stow
step_shell
step_ghostty
step_nvim

log "Done"
if [[ ${#next_steps[@]} -gt 0 ]]; then
    for step in "${next_steps[@]}"; do info "- ${step}"; done
fi
info "- Open a new terminal window."
