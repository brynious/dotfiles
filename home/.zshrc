echo "Bryn. You are confident. You are loved. You will be heard."

# PATH: dedupe, personal bins
typeset -U path PATH
path=(~/.local/bin ~/bin $path)

# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source $ZSH/oh-my-zsh.sh

# Docker CLI completions
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
compinit

# mise
eval "$(mise activate zsh)"

# Misc exports
export MY_UID=$(id -u)
export MY_GID=$(id -g)
export EDITOR='hx'

# start Yazi with `y`, cd to current directory and exit `q`, exit without changing directory `Q`
function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

# fzf key bindings and fuzzy completion
source <(fzf --zsh)

eval "$(mise activate zsh)"
