
# =========================================================
# FUNCTIONS
# =========================================================

# ---------------------------------------------------------
# YAZI — CHANGE SHELL DIRECTORY
# ---------------------------------------------------------

function y() {
    local tmp cwd exit_code

    tmp="$(mktemp -t "yazi-cwd.XXXXXX")" || return 1

    command yazi "$@" --cwd-file="$tmp"
    exit_code=$?

    if [[ -f "$tmp" ]]; then
        cwd="$(command cat -- "$tmp")"
    fi

    if [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]]; then
        builtin cd -- "$cwd" || exit_code=1
    fi

    command rm -f -- "$tmp"

    return $exit_code
}
