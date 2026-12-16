# Fish shell (https://fishshell.com/)

# ----------
# Homebrew
# ----------
if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv | source
end

# -------------
# Environment
# -------------
fish_add_path "$HOME/.local/bin"
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx STM32CubeMX_PATH "/Applications/STMicroelectronics/STM32CubeMX.app/Contents/Resources"

# --------
# Fish
# --------
if status is-interactive
    # Disable the default greeting
    set -g fish_greeting

    # Set colour schema
    set -q fish_color_command; or fish_config theme choose catppuccin-mocha --color-theme=dark
end

# Added by AIM CLI
set -gx PATH "$HOME/.aim/mcp-servers" $PATH
