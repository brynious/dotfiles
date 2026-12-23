typeset -U path fpath

eval "$(/opt/homebrew/bin/brew shellenv)"

source ~/.orbstack/shell/init.zsh 2>/dev/null || :

export PATH="$HOME/.local/bin:$PATH"

# >>> mise:activate >>> managed by mise — do not edit between markers
eval "$(mise activate zsh --shims)"
# <<< mise:activate <<<

export EDITOR="hx"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"
# export AWS_CLI_AUTO_PROMPT=on-partial

# Added by Obsidian
export PATH="$PATH:/Applications/Obsidian.app/Contents/MacOS"
