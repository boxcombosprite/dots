fpath=(
    $ZDOTDIR/prompt
    $fpath
)

() {
    local funcs=$ZDOTDIR/func

    typeset -TUg +x FPATH=$funcs:$FPATH fpath

    if [[ -d $funcs ]]; then
        autoload ${=$(cd "$funcs" && echo *)}
    fi
}

unsetopt globcomplete
unsetopt menucomplete
setopt promptsubst
setopt multios
setopt interactivecomments
setopt numericglobsort
setopt localoptions
setopt localtraps
setopt sharehistory
setopt extendedhistory
setopt appendhistory
setopt incappendhistory
setopt histignorealldups
setopt completeinword
setopt alwaystoend
setopt automenu

autoload -Uz promptinit
promptinit
prompt witch

eval $(dircolors)

# The following lines were added by compinstall

zstyle ':completion:*' completer _oldlist _expand _complete _ignored _match _correct _approximate
zstyle ':completion:*' completions 1
zstyle ':completion:*' file-sort modification
zstyle ':completion:*' glob 1
zstyle ':completion:*' ignore-parents parent pwd .. directory
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' matcher-list '+' 'm:{[:lower:]}={[:upper:]} m:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' max-errors 2
zstyle ':completion:*' menu select=long
zstyle ':completion:*' prompt '%e errors'
zstyle ':completion:*' substitute 'NUMERIC == 2'
zstyle ':completion:*' use-compctl false
zstyle :compinstall filename '/home/pasta/.zsh/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000
setopt notify
bindkey -e
# End of lines configured by zsh-newuser-install

export VISUAL=emacs
autoload edit-command-line; zle -N edit-command-line
autoload -Uz tetriscurses
zle -N page-last-command
zle -N fh

# bindkey -M vicmd v edit-command-line
# bindkey -M viins '^[.' insert-last-word
bindkey -M main '^y' autosuggest-accept
# bindkey -M vicmd s prepend-doas
# bindkey -M vicmd '^x^p' page-last-command
# bindkey -M vicmd '^r' fh


alias ls='ls --color=auto'
alias vim='nvim'
alias vxxd='vim -b -c ":%!xxd" -c "set nomodified ft=xxd"'
alias vide='vim -c ":10 sp | term" -c ":Neotree" -c ":wincmd h"'
alias cmctl='sudo connmanctl'
alias td='cd $(mktemp -d)'
alias xo='xdg-open'

typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)
ZSH_HIGHLIGHT_STYLES[comment]='fg=grey,dim'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=cyan'

[[ ! -r '/home/pasta/.opam/opam-init/init.zsh' ]] || source '/home/pasta/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null

if ! pgrep -u "$USER" ssh-agent > /dev/null; then
    ssh-agent -t 1h > "$XDG_RUNTIME_DIR/ssh-agent.env"
fi
if [ ! -f "$SSH_AUTH_SOCK" ]; then
    source "$XDG_RUNTIME_DIR/ssh-agent.env" >/dev/null
fi

export GPG_TTY=$(tty)

# zle-keymap-select () {
#     case $KEYMAP in
#         vicmd) printf "\033[2 q";;
#         viins|main) printf "\033[5 q";;
#     esac
# }
#
# zle-line-init () {
#     zle -K viins
#     printf "\033[5 q"
# }
#
# zle -N zle-keymap-select
# zle -N zle-line-init

# plugins
source $ZDOTDIR/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source $ZDOTDIR/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# vim: ts=4 sts=4 sw=4 expandtab
