# find a value in a json object using path (e.g. a.b.c)
jqfind() {
  /nix/store/5gzyrb8fdgqcj9qyg0dhz5c20m0k4b78-jq-1.8.2-bin/bin/jq '{"path": ([path(.. | select('$1'))|map(if type=="number" then "[\(.)]" else tostring end)|join(".")|split(".[]")|join("[]")]|unique|map("."+.)|.[]), "value": (.. | select('$1'))}'
}

# find and replace
rgr() {
  rg --null -l "$1" | xargs -0 sed -i "s/$1/$2/g"
}

# Commands that should be applied only for interactive shells.
[[ $- == *i* ]] || return

# Save history in memory
HISTSIZE=10000
# Save history to disk (will have to grep ~/.bash_history for full listing)
HISTFILESIZE=2000000
# Append to history instead of overwrite
shopt -s histappend
# Ignore redundant or space commands
HISTCONTROL=ignoreboth
# Ignore more
HISTIGNORE='ls:ll:l:pwd:clear:history'
# Set time format
HISTTIMEFORMAT='%F %T '
# Multiple commands on one line show up as a single line
shopt -s cmdhist

# Up/Down history search
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# Aliases
alias -- ~='cd ~'
alias -- ..='cd ..'
alias -- ...='cd ../..'
alias -- ....='cd ../../..'
alias -- .....='cd ../../../..'
alias -- ......='cd ../../../../..'

alias -- eza='eza --icons auto --color auto --git'

alias -- ls=eza
alias -- la='eza -al'
alias -- ll='eza -l'
alias -- lt='eza --tree'

alias -- ltmp='fd --one-file-system --base-directory / --type f --hidden --exclude "{tmp,etc/passwd,home/jeosas/.cache}"'

alias -- fd='fd --hidden'

alias -- nv=nvim

if [[ -n "${GHOSTTY_RESOURCES_DIR}" ]]; then
  builtin source "${GHOSTTY_RESOURCES_DIR}/shell-integration/bash/ghostty.bash"
fi

if [[ :$SHELLOPTS: =~ :(vi|emacs): ]]; then
  eval "$(fzf --bash)"
fi

if [ "$TERM" = xterm-ghostty ]; then
  fastfetch
fi

eval "$(direnv hook bash)"

if [[ $TERM != "dumb" ]]; then
  eval "$(starship init bash --print-full-init)"
fi
