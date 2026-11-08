echo "Bryn. You are confident. You are loved. You will be heard."

eval "$(~/.local/bin/mise activate zsh)"

source /opt/homebrew/opt/spaceship/spaceship.zsh

source <(fzf --zsh)
# export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
# export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
# export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
autoload -U compinit; compinit
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh
# source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
