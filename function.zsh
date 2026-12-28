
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

# ---------------------------------------------------------
# HUNTER CARD: profil laptop bertema quest (fastfetch)
# ---------------------------------------------------------

function hunter() {
    local dir="$HOME/.config/fastfetch"
    local -a logo

    # Gambar monster hanya bisa tampil di Kitty; terminal lain: teks saja
    if [[ "$TERM" == xterm-kitty && -r "$dir/monster.png" ]]; then
        logo=(--logo-type kitty-direct --logo "$dir/monster.png"
              --logo-width 28 --logo-height 11 --logo-padding-right 3)
    fi

    fastfetch -c "$dir/hunter.jsonc" "${logo[@]}" "$@"
}
