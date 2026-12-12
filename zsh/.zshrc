# Enable Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Exports
export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.local/bin:$PATH"
export STM32CubeMX_PATH="/Applications/STMicroelectronics/STM32CubeMX.app/Contents/Resources"

# zsh-autocomplete must be loaded before Oh My Zsh initializes completions.
source "$ZSH/custom/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh"

# Oh-my-zsh plugins
plugins=(
    # Version control
    git

    # Cloud & Infrastucture
    docker
    docker-compose
    kubectl
    helm
    terraform
    aws
    ansible

    # Programming
    python
    pip
    node
    npm

    # Productivity
    sudo
    extract
    colorize
    dotenv

    # Community
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-history-substring-search
)

# Load oh-my-zsh
source $ZSH/oh-my-zsh.sh

# Load Powerlevel10k
source ~/.oh-my-zsh/custom/themes/powerlevel10k/powerlevel10k.zsh-theme

# Bind keys for history substring search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Powerlevel10k config
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
