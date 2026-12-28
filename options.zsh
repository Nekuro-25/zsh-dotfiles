# =========================================================
# SHELL OPTIONS & KEYBINDING
# =========================================================

unsetopt BEEP
setopt NO_FLOW_CONTROL
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS

setopt COMPLETE_IN_WORD
setopt ALWAYS_TO_END

# Mode emacs
bindkey -e

# KEMBALIKAN TAB KE STANDAR ZSH
bindkey '^I' expand-or-complete
