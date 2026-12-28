# =========================================================
# TOOLS & PLUGINS
# =========================================================

# PROMPT
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

# ZOXIDE
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

# COMMAND NOT FOUND — PKGFILE
if [[ -f /usr/share/doc/pkgfile/command-not-found.zsh ]]; then
    source /usr/share/doc/pkgfile/command-not-found.zsh
fi

# DIRENV
if command -v direnv >/dev/null 2>&1; then
    eval "$(direnv hook zsh)"
fi

# HISTORY SUBSTRING SEARCH
if [[ -f /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh
    bindkey '^[[A' history-substring-search-up
    bindkey '^[[B' history-substring-search-down
    bindkey -M vicmd 'k' history-substring-search-up
    bindkey -M vicmd 'j' history-substring-search-down
fi

# AUTOSUGGESTIONS
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#7689c5"
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# SYNTAX HIGHLIGHTING — PALING AKHIR
if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
