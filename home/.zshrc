# zmodload zsh/zprof

echo "Bryn. You are confident. You are loved. You will be heard."

# >>> mise:activate >>> managed by mise — do not edit between markers
eval "$(mise activate zsh)"
# <<< mise:activate <<<

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY        # share history across open shells
setopt HIST_IGNORE_SPACE    # leading space = not saved
setopt HIST_IGNORE_ALL_DUPS # drop older duplicate entries
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

# edit current command in default editor
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line
bindkey '^xe' edit-command-line

# yazi: 'y' to launch; quitting with 'q' changes directory
y() {
	local tmp cwd
	tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd <"$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

hxm() {
	HELIX_RUNTIME="$HOME/Documents/GitHub/helix/runtime" "$HOME/Documents/Github/helix/target/release/hx" "$@";
}

# Allow Ctrl-z to toggle between suspend and resume https://github.com/helix-editor/helix/wiki/Recipes
function Resume {
  fg
  zle push-input
  BUFFER=""
  zle accept-line
}
zle -N Resume
bindkey "^Z" Resume

# completion (full rebuild at most once per day)
autoload -Uz compinit
_zcd_stale=(${ZDOTDIR:-$HOME}/.zcompdump(N.mh+24))
if (( $#_zcd_stale )); then
	compinit
else
	compinit -C
fi
unset _zcd_stale

source <(fzf --zsh)
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

# starship
if (( $+commands[starship] )); then
	eval "$(starship init zsh)"

	# OSC 133 semantic prompt marks for tmux previous/next-prompt.
	# A (prompt start): prepended to PROMPT, re-emitted on every redraw.
	# C (output start): emitted after Enter, before command output.
	autoload -Uz add-zsh-hook
	_osc133_output_start() { print -n '\e]133;C\e\\'; }
	add-zsh-hook preexec _osc133_output_start
	PROMPT=$'%{\e]133;A\e\\%}'"$PROMPT"
fi

# spaceship
# SPACESHIP_PROMPT_ORDER=(
# 	dir git ruby golang rust node java docker venv exec_time line_sep jobs char
# )
# SPACESHIP_CHAR_SUFFIX=""
# SPACESHIP_DIR_TRUNC=3
# SPACESHIP_GIT_STATUS_STASHED=""
# SPACESHIP_EXEC_TIME_ELAPSED=3

# if [[ -r $HOME/.zsh/spaceship/spaceship.zsh ]]; then
# 	source "$HOME/.zsh/spaceship/spaceship.zsh"

# 	# OSC 133 semantic prompt marks for tmux previous/next-prompt.
# 	# A (prompt start) is emitted inside the prompt so it survives async redraws.
# 	# C (output start) is emitted after Enter, before command output.
# 	autoload -Uz add-zsh-hook
# 	_osc133_output_start() { print -n '\e]133;C\e\\'; }
# 	add-zsh-hook preexec _osc133_output_start
# 	functions[_spaceship_prompt_orig]=$functions[spaceship::prompt]
# 	spaceship::prompt() {
# 		print -rn -- $'%{\e]133;A\e\\%}'
# 		_spaceship_prompt_orig "$@"
# 	}
# fi

# FERGUS STUFF START

# alias pull="~/scripts/fergus-linear-script.sh"

# # aws cli completion (bash-style, must come after compinit)
# autoload -Uz bashcompinit && bashcompinit
# (( $+commands[aws_completer] )) && complete -C "${commands[aws_completer]}" aws

# # aws login stuff
# adev() { source assume admin_permission_dev-548407304677 -d 8h "$@"; }

# FERGUS STUFF END

source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# zprof
