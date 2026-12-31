# fzf集成
eval "$(fzf --zsh)"

# fzf默认命令
export FZF_DEFAULT_COMMAND="fd --hidden --exclude .git"
export FZF_CTRL_T_COMMAND="fd --hidden --exclude .git"
export FZF_ALT_C_COMMAND="fd --type d --hidden --exclude .git"

# fzf默认选项
export FZF_DEFAULT_OPTS="
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8
--color=selected-bg:#45475A
--color=border:#6C7086,label:#CDD6F4
--prompt=' ❯ '
--wrap=word
--layout=default
--highlight-line
--info=inline-right
--border=none
--input-border=line
--list-border=none
--preview-border=line
--bind 'ctrl-d:clear-multi'
"

v() {
    fd --type f --hidden --exclude .git --print0 |
    fzf --multi --read0 --print0 |
    xargs -0 -r -n 1 -P 0 sh -c 'setsid -f kitty ${EDITOR:-nvim} "$1" </dev/null >/dev/null 2>&1' _
}
