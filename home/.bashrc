#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
# PS1='[\u@\h \W]\$ '  # Starship provides the prompt below.

# Starship prompt; colors come from Noctalia's kitty palette.
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
fi
