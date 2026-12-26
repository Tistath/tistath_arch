# 命令搜索路径
export PATH=${PATH}:/home/tistath/.local/bin

# 编码
export LANG=en_US.UTF-8

# XDG
export XDG_CONFIG_HOME=${HOME}/.config
export XDG_DATA_HOME=${HOME}/.local/share
export XDG_STATE_HOME=${HOME}/.local/state
export XDG_CACHE_HOME=${HOME}/.cache

# 编辑器
export EDITOR=nvim
# 可视编辑器
export VISUAL=nvim

# 分页器
export PAGER=less

# 浏览器
export BROWSER=zen-browser

# fzf默认命令
export FZF_DEFAULT_COMMAND="fd --type f --hidden --exclude .git"
export FZF_CTRL_T_COMMAND="fd --type f --hidden --exclude .git"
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
"

# 命令历史
export HISTFILE=${HOME}/.zsh_history

export HISTSIZE=65535

export SAVEHIST=65535
