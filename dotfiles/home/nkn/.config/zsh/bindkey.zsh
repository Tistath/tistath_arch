# 编辑命令行
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

bindkey '^A' beginning-of-line
bindkey '^E' end-of-line

bindkey '^L' clear-screen

bindkey -s '^X^F' "v\n"

bindkey -s '^X^Y' "yzc\n"

bindkey -s '^X^H' "htop\n"

bindkey -s '^X^G' "lazygit\n"
