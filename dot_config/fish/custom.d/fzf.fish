# FZF Configuration
# =================
# Key bindings come from the fzf.fish plugin (fisher). Change them with fzf_configure_bindings.

set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'

# Catppuccin Mocha colors, previews with bat/eza.
set -gx FZF_DEFAULT_OPTS "--height=40% --layout=reverse --border=rounded --info=inline \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8"
set -gx fzf_preview_dir_cmd 'eza --all --color=always --icons'
set -gx fzf_fd_opts --hidden --exclude=.git
