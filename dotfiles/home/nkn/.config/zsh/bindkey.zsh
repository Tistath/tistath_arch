# 编辑命令行
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^V' edit-command-line

bindkey -s '^Y' "yzc\n"

bindkey -s '^H' "htop\n"

bindkey -s '^G' "lazygit\n"
