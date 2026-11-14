# must be first line
echo "Bryn. You are confident. You are loved. You will be heard."

# history
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY      # share history across open shells
setopt HIST_IGNORE_SPACE  # commands starting with a space are not saved

# edit current command in default editor
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line
bindkey '^xe' edit-command-line

# environment
export EDITOR="hx"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"

eval "$(~/.local/bin/mise activate zsh)"

# functions
mkcd () { mkdir -p "$1" && cd "$1"; }
cdl () { cd "$1" && ls -la; }
most_used () {
  fc -ln 1 | awk '{a[$1]++} END {for (i in a) print a[i], i}' | sort -rn | head
}

# zsh tab-completion
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit
compinit -C
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'CLICOLOR_FORCE=1 ls -1G $realpath'

source <(fzf --zsh)
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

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
export SPACESHIP_CHAR_SUFFIX=""
export SPACESHIP_DIR_TRUNC=3
export SPACESHIP_GIT_STATUS_STASHED=""
export SPACESHIP_EXEC_TIME_ELAPSED=3
source "$(brew --prefix)/opt/spaceship/spaceship.zsh" 2>/dev/null

# must be last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
