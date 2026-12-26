# paru模糊安装
prs() {
    local pkgs
    pkgs=$({ pacman -Slq ; paru -Slq aur } | fzf --multi --preview 'paru -Si {1}' --preview-window 'right:50%:wrap')
    [[ -n "$pkgs" ]] || return
    paru -S ${(f)pkgs}
}

# paru模糊卸载
prr() {
    local pkgs
    pkgs=$(paru -Qq | fzf --multi --preview 'paru -Qi {1}' --preview-window 'right:50%:wrap')
    [[ -n "$pkgs" ]] || return
    paru -R ${(f)pkgs}
}
