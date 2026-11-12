# must be first line
echo "Bryn. You are confident. You are loved. You will be heard."

# mise
eval "$(~/.local/bin/mise activate zsh)"

# edit current command in default editor
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line
bindkey '^xe' edit-command-line

# functions
mkcd () { mkdir -p "$1" && cd "$1"; }
cdl () { cd "$1" && ls -la; }
most_used () {
  history | awk '{a[$2]++}END{for(i in a){print a[i] " " i}}' | sort -rn | head
}

source /opt/homebrew/opt/spaceship/spaceship.zsh

source <(fzf --zsh)

# completion
autoload -U compinit; compinit

source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

# must be last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# man page formatting
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"
