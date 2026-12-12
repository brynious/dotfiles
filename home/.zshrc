# must be first line
echo "Bryn. You are confident. You are loved. You will be heard."

# yazi — alias to 'y' & exiting w/ 'q' changes directory
function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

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

source <(fzf --zsh)
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

# spaceship
export SPACESHIP_PROMPT_ORDER=(
  dir git ruby golang rust node java docker venv exec_time line_sep jobs char
)
export SPACESHIP_CHAR_SUFFIX=""
export SPACESHIP_DIR_TRUNC=3
export SPACESHIP_GIT_STATUS_STASHED=""
export SPACESHIP_EXEC_TIME_ELAPSED=3
source "$HOME/.zsh/spaceship/spaceship.zsh" 2>/dev/null
# OSC 133 semantic prompt marks, used by tmux previous/next-prompt
# (copy mode C-p / C-n). A = prompt start, C = command output start.
# spaceship::prompt is wrapped so the A mark is re-emitted on every redraw;
# spaceship's async reset-prompt clears the line and erases a mark printed once in precmd.
# Must be after spaceship.zsh sourced.
autoload -Uz add-zsh-hook
_osc133_prompt_start() { print -n '\e]133;A\e\\' }   # before prompt is drawn
_osc133_output_start() { print -n '\e]133;C\e\\' }   # after Enter, before output
add-zsh-hook precmd  _osc133_prompt_start
add-zsh-hook preexec _osc133_output_start
functions[_spaceship_prompt_orig]=$functions[spaceship::prompt]
spaceship::prompt() {
  print -rn -- $'%{\e]133;A\e\\%}'
  _spaceship_prompt_orig "$@"
}

# >>> mise:activate >>> managed by mise — do not edit between markers
# eval "$(mise activate zsh)"
eval "$($HOME/.local/bin/mise activate zsh)"
# <<< mise:activate <<<

source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
