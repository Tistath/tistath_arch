# pacman模糊安装
pms() {
    local pkgs
    pkgs=$(pacman -Slq | fzf --multi --preview 'pacman -Si {1}' --preview-window 'right:50%:wrap')
    [[ -n "$pkgs" ]] || return
    sudo pacman -S ${(f)pkgs}
}

# pacman模糊卸载
pmr() {
    local pkgs
    pkgs=$(pacman -Qq | fzf --multi --preview 'pacman -Qi {1}' --preview-window 'right:50%:wrap')
    [[ -n "$pkgs" ]] || return
    sudo pacman -R ${(f)pkgs}
}
