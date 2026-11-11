echo "Bryn. You are confident. You are loved. You will be heard."

eval "$(~/.local/bin/mise activate zsh)"

# --- Functions ---
mkcd () { mkdir -p "$1" && cd "$1"; }
cdl () { cd "$1" && ls -la; }
most_used () {
  history | awk '{a[$2]++}END{for(i in a){print a[i] " " i}}' | sort -rn | head
}

source /opt/homebrew/opt/spaceship/spaceship.zsh

# Open in a popup if on tmux or Zellij, otherwise use --height mode
export FZF_DEFAULT_OPTS='--height 40% --popup bottom,40% --layout reverse --border top'
source <(fzf --zsh)

# completion
autoload -U compinit; compinit

# export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
# export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
# export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh
zstyle ':completion:*' menu no
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup
zstyle ':fzf-tab:*' popup-min-size 80 12

# must be last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
