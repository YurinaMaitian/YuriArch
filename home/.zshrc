# ~/.zshrc — light Material You / Starship shell

[[ -o interactive ]] || return

# Completion
autoload -Uz compinit
compinit -i

# Fish-like autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

# Small quality-of-life aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias ..='cd ..'
alias ...='cd ../..'

# Autosuggestion / syntax highlighting colors from the current light palette
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#74777c'
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#526070,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#6a596b'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#526070'
ZSH_HIGHLIGHT_STYLES[path]='fg=#5a5f66'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ba1a1a'

# Must be sourced after compinit; keep at the end.
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Starship prompt (same Noctalia palette as bash/kitty)
eval "$(starship init zsh)"
