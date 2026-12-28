# =========================================================
# COMPLETION (ZSH NATIVE - MAXIMUM OVERDRIVE)
# =========================================================

# ---------------------------------------------------------
# FPATH & COMPINIT
# ---------------------------------------------------------
typeset -U fpath
# Pastikan zsh-completions bawaan Arch ikut terbaca
fpath=(/usr/share/zsh/plugins/zsh-completions/src /usr/share/zsh/site-functions $fpath)

autoload -Uz compinit
typeset -g _zcompdump="${ZDOTDIR:-$HOME}/.zcompdump"

if [[ -f "$_zcompdump" ]] && \
   (( $(date +%s) - $(date +%s -r "$_zcompdump") < 86400 )); then
    compinit -C
else
    compinit
fi
unset _zcompdump

# ---------------------------------------------------------
# FUZZY MATCHING (Cerdas & Toleran Typo)
# ---------------------------------------------------------
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|=*' \
  'l:|=* r:|=*'

# ---------------------------------------------------------
# TAMPILAN MENU & BLOK UI
# ---------------------------------------------------------
# Navigasi panah/Tab
zstyle ':completion:*' menu select

# Kelompokkan hasil
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-dirs-first true

# Header Grup (Warna Biru Es + Ikon Nerd Font)
zstyle ':completion:*:descriptions' format $'%F{#8fa8f2}%B󰅶 %d%b%f'

# Prompt saat daftar terlalu panjang (Gaya blok UI)
zstyle ':completion:*' list-prompt $'%S%F{#0d1433}%K{#a8c4ff} 󰅶 Item %p dari %m — TAB lanjut, CTRL+C batal %k%f%s'
zstyle ':completion:*' select-prompt $'%S%F{#0d1433}%K{#a8c4ff} 󰅶 Pilih %p dari %m — ENTER pilih, TAB lanjut %k%f%s'

# ---------------------------------------------------------
# PEWARNAAN SPESIFIK (Ramai tapi Rapi)
# ---------------------------------------------------------
# Warna dasar dari LS_COLORS
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Kustomisasi warna spesifik untuk kategori
zstyle ':completion:*:*:aliases' list-colors "al=1;38;5;140"       # Ungu
zstyle ':completion:*:*:functions' list-colors "fu=1;38;5;135"     # Magenta
zstyle ':completion:*:*:builtins' list-colors "bu=1;38;5;178"      # Emas
zstyle ':completion:*:*:commands' list-colors "ex=1;38;5;114"      # Hijau
zstyle ':completion:*:*:directories' list-colors "di=1;38;5;111"   # Biru
zstyle ':completion:*:*:files' list-colors "fi=1;38;5;254"         # Putih

# Warna untuk koreksi typo
zstyle ':completion:*:corrections' format $'%F{#86d6a8}%B󰅶 Koreksi: %d (typo?)%b%f'
zstyle ':completion:*:warnings' format $'%F{#e0626a}%B󰅶 Tidak ditemukan: %d%b%f'

# ---------------------------------------------------------
# FITUR CERDAS LAINNYA
# ---------------------------------------------------------
# Tampilkan deskripsi opsi (verbose)
zstyle ':completion:*' verbose yes
zstyle ':completion:*:options' description 'yes'

# Prioritas urutan grup (Direktori -> Eksekusi -> Alias -> File)
zstyle ':completion:*:descriptions' format $'%F{#8fa8f2}%B󰅶 %d%b%f'
zstyle ':completion:*' tag-order \
  'local-directories directory-stack path-directories' \
  'executables' \
  'aliases' \
  'builtins functions commands' \
  'files' \
  '!'

# ---------------------------------------------------------
# DETAIL PROSES KHUSUS (kill)
# ---------------------------------------------------------
# Menampilkan PID, CPU%, RAM%, dan Command lengkap dengan warna
zstyle ':completion:*:*:kill:*:processes' command 'ps -u $USER -o pid,%cpu,%mem,tty,cputime,cmd --sort=-%cpu'
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'

# ---------------------------------------------------------
# CACHE COMPLETION
# ---------------------------------------------------------
_zcache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/.zcompcache"
command mkdir -p -- "$_zcache"
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$_zcache"
unset _zcache
