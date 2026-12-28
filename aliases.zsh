# =========================================================
# ALIASES
# =========================================================

# ---------------------------------------------------------
# NAVIGATION
# ---------------------------------------------------------

alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias pj="cd ~/projects"

# ---------------------------------------------------------
# MODERN TOOLS — INTERACTIVE SHELL
# ---------------------------------------------------------

if [[ -o interactive ]]; then
    alias ls="eza --icons --group-directories-first"
    alias la="eza -A --icons --group-directories-first"
    alias ll="eza -lah --icons --group-directories-first --git"
    alias cat="bat --paging=never"
    alias cls="clear"
fi

# ---------------------------------------------------------
# ZSH CONFIGURATION
# ---------------------------------------------------------

alias zshc="$EDITOR ~/.zshrc"
alias zshr='exec zsh'

# ---------------------------------------------------------
# GIT — LAZYGIT
# ---------------------------------------------------------

alias lg='lazygit'
alias lgd='lazygit --debug'
alias lgs='lazygit -p "$(git rev-parse --show-toplevel 2>/dev/null || echo .)"'

alias gs="git status -sb"
alias gd="git diff"
alias gl="git log --oneline -n 10"

# Repo misc-dotfiles (file tetap di ~/.config): gmisc status, gmisc add -u, ...
alias gmisc='git --git-dir=$HOME/.local/share/misc-dotfiles.git --work-tree=$HOME/.config'
