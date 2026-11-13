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

source "$(brew --prefix)/opt/spaceship/spaceship.zsh" 2>/dev/null
# source /opt/homebrew/opt/spaceship/spaceship.zsh

source <(fzf --zsh)

# completion
autoload -Uz compinit
compinit -C

source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

# must be last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# man page formatting
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"

# spaceship
export SPACESHIP_PROMPT_ORDER=(
  dir
  git
  ruby
  golang
  rust
  node
  java
  docker
  venv
  exec_time
  line_sep
  jobs
  char
)
# export SPACESHIP_CHAR_SYMBOL="❯ "
export SPACESHIP_CHAR_SUFFIX=""
export SPACESHIP_DIR_TRUNC=3
export SPACESHIP_GIT_STATUS_STASHED=""
export SPACESHIP_EXEC_TIME_ELAPSED=3
