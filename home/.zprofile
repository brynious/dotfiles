typeset -U path fpath

eval "$(/opt/homebrew/bin/brew shellenv)"

source ~/.orbstack/shell/init.zsh 2>/dev/null || :

export EDITOR="hx"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"

# >>> mise:activate >>> managed by mise — do not edit between markers
eval "$($HOME/.local/bin/mise activate zsh --shims)"
# <<< mise:activate <<<
