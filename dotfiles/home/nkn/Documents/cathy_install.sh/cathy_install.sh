#!/usr/bin/env bash

# 系统盘制作
## 进入https://cachyos.org/download/，点击Desktop Edition下的Download Desktop Edition下的Direct
## lsblk
## dd if=cathyos.iso of=/dev/sdX bs=4M status=progress conv=fsync
## sync

## 重启并狂按Del等，选择Security或Boot，将Secure Boot设为Disabled
## 重启并狂按Esc或F12等，选择U盘启动，选普通CathyOS

# 系统安装
## 联网
## 点击Launch installer
## 设置语言、时区、键盘布局
## 选择Grub引导
## 抹除磁盘
## 选择niri桌面
## 选择软件包
## 创建用户
## 安装

set -euo pipefail

# 关闭steam自启动
echo "Hidden=True" | sudo tee -a /etc/xdg/autostart/steam.desktop

## 安装Zsh Shell

sudo pacman -S archlinuxcn-keyring

sudo pacman -S      \
archlinuxcn-keyring \ # 仓库密钥
git                 \ # 版本管理 
paru                \ # AUR助手
rust                  # blink.cmp依赖

paru -S          \
watt-toolkit-bin   # 加速github，steam等

sudo pacman -S  \
neovim          \ # 文本编辑器
tree-sitter-cli \ # 语法树解析，treesitter依赖
clang           \ # C/C++前后端
python-pylatexenc # markdown的LaTeX依赖
paru -S         \
libtexprintf      # markdown的LaTeX依赖

sudo pacman -S \
kitty          \ # 终端
zsh            \ # shell
fzf            \ # Zsh的模糊历史搜索后端
fastfetch      \ # 系统信息展示
rsync          \ # 高效复制
htop           \ # 系统监测工具
fd             \ # 快速目录搜索，yazi依赖
ripgrep        \ # 高速文本搜索，yazi依赖
ripgrep-all    \ # 更多格式文件的内容搜索
zoxide         \ # 智能目录跳转
eza            \ # 美化列出子项目
imv            \ # 图片查看器
mpv              # 视频查看器

sudo pacman -S  \
zen-browser-bin   # Zen浏览器

sudo pacman -S   \ 
waybar           \ # 状态栏
swaybg           \ # 壁纸
swaylock-effects \ # 屏保
fnott            \ # 消息通知
libnotify        \ # 桌面通知库
wl-clipboard     \ # 底层剪切板
copyq              # 图形化高级剪切板

sudo pacman -S \
yazi           \ # 文件查看工具
7zip           \ # yazi的压缩包预览后端
imagemagick    \ # yazi的图片、字体等预览后端
poppler        \ # yazi的pdf预览后端
resvg          \ # yazi的SVG（矢量图）预览后端
trash-cli        # yazi的回收站控制工具

sudo pacman -S      \
fcitx5              \ # 输入法
fcitx5-rime         \ # 中州韵，桥接中文输入法
fcitx5-gtk          \ # 使输入法在GTK应用中可用
fcitx5-qt           \ # 使输入法在QT应用中可用
rime-ice-pinyin-git   # 雾凇拼音

sudo pacman -S         \
zathura                \ # PDF查看工具
zathura-pdf-mupdf      \ # PDF渲染后端
tesseract-data-eng     \ # PDF英文语言包
tesseract-data-chi_sim   # PDF中文语言包

paru -S                \
qqmusic-bin            \ # QQ音乐
linuxqq                \ # QQ
wechat-universal-bwrap   # 隐私版微信

pacman -S          \ # catppuccin/sddm依赖
qt6-svg            \
qt6-declarative    \
qt5-quickcontrols2

# 设置shell
chsh -s /usr/bin/zsh

# 添加可执行权限
chmod +x ~/.config/fzf/*
chmod +x ~/.local/bin/*

# 修改远程仓库地址
cd ~/tistath_arch
git remote set-url origin git@github.com:Tistath/tistath_arch.git

echo "运行niri msg outputs以查看显示接口与最佳屏幕参数，更改niri配置中output块的参数"
echo "将~/.config/yazi/yazi.toml中的max_width和max_height改为显示器宽度 * 4 / 9和显示器高度"
ya pkg add yazi-rs/plugins:git
ya pkg add uhs-robert/recycle-bin

# fsh主题
fast-theme XDG:catppuccin-mocha

# 安装 treesitter 解析器
nvim --headless                                                                                                                                                        \
  "+TSInstallSync c cpp python lua html xml css make cmake latex markdown markdown_inline bash zsh json ini kdl toml yaml regex vim vimdoc gitcommit gitignore" \
  +qa

# 构建blink.cmp
nvim --headless                                                            \
  "+lua require('lazy').build({ plugins = { 'blink.cmp' }, wait = true })" \
  +qa

# 门户设置深色主题
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"

mkdir -p ~/wechat-shared
ls /usr/bin/wechat*
echo "编辑脚本（以/usr/bin/wechat-universal为例），在exec bwrap与/opt/wechat/wechat \"$@\"之间插入一行"
echo "--bind /home/tistath/wechat-shared /home/tistath/wechat-shared"

# watt-toolkit
## 初始化证书数据库并信任证书
mkdir -p ~/.pki/nssdb
certutil -N -d ~/.pki/nssdb
cd ~/.local/share/Steam++/Plugins/Accelerator/
cp SteamTools.Certificate.cer SteamTools.Certificate.pem
sudo trust anchor --store SteamTools.Certificate.cer
sudo trust anchor --store SteamTools.Certificate.pem
sudo chmod a+w /etc/hosts
## 配置
cd ~/.local/share/Steam++/Settings/
sed -i -E 's/^([[:space:]]*).*StartDefaultPageName.*$/\1"StartDefaultPageName": "Accelerator-CommunityFix"/' /home/nkn/.local/share/Steam++/Settings/UISettings.json
sed -i -E 's/^([[:space:]]*).*Theme.*$/\1"Theme": "Dark",/' /home/nkn/.local/share/Steam++/Settings/UISettings.json

# 刷新grub
sudo grub-mkconfig -o /boot/grub/grub.cfg

# 壁纸
# 文字：在艺术字体网站https://patorjk.com/software/taag/，使用Tmplr字体
# 图片生成：在在线图片编辑网站https://www.photopea.com/，使用catppuccinhttps://github.com/catppuccin/catppuccin的mocha-Base背景，mocha-Surface1文字，JetBrains Mono字体
#
#
#
#### Watt-Toolkit配置
#
#```
#
#- 加速github：见[Zen浏览器配置](#72-zen浏览器配置)
#
#>[!NOTE]若Steam未被加速：在Steam中，打开任意游戏，按Shift+Tab，点击进入内置浏览器，在`chrome://settings`的安全中加入后缀名从cer改成pem的证书
#
#- 左下角设置中：
#
#    - 界面设置：
#
#        - `启动时默认打开页面`设为`网络加速`
#
#        - `主题`设为`深色`
#
#
#### Zen浏览器配置
#
#- 点击左上角三点，在`Settings`中：
#
#    - [Languages](about:preferences#languages)：
#
#        - `Browser Language`设为`简体中文`
#
#    - [界面外观](about:preferences#zenLooks)：
#
#        - `侧边栏和标签页布局`：
#
#            - `浏览器布局`选择`侧边+顶部工具栏`
#
#            - `将新建标签页按钮移动到顶部`改为`false`
#
#    - [账户与同步](about:preferences#sync)：
#
#        - 登录Mozilla账户
#
#    - [主页与启动](about:preferences#home)：
#
#        - `Firefox主页`：
#
#            - `搜索`设为`false`
#
#            - `快捷方式`设为`false`
#
#            - `Zen徽标`设为`false`
#
#    - [搜索](about:preferences#search)：
#
#        - `默认搜索引擎`选择`Bing`
#
#    - [隐私与安全](about:preferences#privacy)：
#
#        - `连接与软件安全`：
#
#            - [高级设置](about:preferences#connectionSecurity)：
#
#                - `证书`：
#
#                    - `管理证书 `：
#
#                        - `证书颁发机构`：
#
#                            - `导入`：`~/.local/share/Steam++/Plugins/Accelerator/SteamTools.Certificate.cer`
#
#    - [外观](about:preferences#appearance)：
#
#        - `网站外观`设为`深色`
#
#    - [下载](about:preferences#downloads)：
#
#        - `保存文件至`改为`/home/tistath/Downloads`
#
#        - `文件与应用程序`
#
#            - `操作`改为`每次都问我`
#
#            - `Zen处理其他文件的方式`改为`询问要打开还是保存文件`
#
#    - [标签页与浏览](about:preferences#tabsBrowsing)：
#
#        - `媒体`：
#
#            - `播放采用 DRM 的内容`设为true（使得B站可以播放HDML5，如果无法播放音频就再装一个旧的兼容版ffmpeg4.4）
#
#    - [无障碍](about:preferences#accessibility)：
#
#        - `字体`：
#
#            - `字体系列`改为`JetBrainsMono Nerd Font`
#
#    - [语言](about:preferences#languages)：
#
#        - `网站语言`：
#
#            - 添加`Chinese [zh]`、`Chinese (China) [zh-cn]`
#
#    - Themes：右键左侧或上方，选择编辑主题，选择第三页第一个，明度拉到0.8
#
#    - [Config](about:config)：
#
#        - 将`zen.urlbar.replace-newtab`设为`false`
#
#    - [Bing](https://cn.bing.com/)：
#
#        - 右上角`账户图标`：
#
#            - `外观`设为`深色`
#
#    - [Bilibili](https://www.bilibili.com/)：
#
#        - 头像处悬停，设置主题为`深色`
#
#    - `书签栏`：
#
#        - 点击`右上角三点`：
#
#            - `书签`：
#
#                - `显示书签工具栏`
#
#    - `工具栏`：
#
#        - 右键上方工具栏空白处，选择`定制工具栏`
#
#        - 将`导入书签`拖到下方候选
#
#    - `主页`：
#
#        - 设置`壁纸`
#
#    - `扩展栏`：
#
#        - 点击搜索栏右侧`扩展`图标
#
#        - 右键`沉浸式翻译 - AI 双语网页翻译 | PDF翻译 | 视频翻译 | 漫画翻译`图标
#
#        - 点击`固定到工具栏`
#
#    - `扩展`：
#
#        - `沉浸式翻译 - AI 双语网页翻译 | PDF翻译 | 视频翻译 | 漫画翻译`
#
#        - `猫抓`



#### Git配置
#
#- 生成SSH密钥
#```bash
#ssh-keygen -t ed25519 -C "eta_gamma_omega@qq.com"
#回车保存至默认路径
#输入密码
#```
#
#- 复制公钥
#```bash
#cat ~/.ssh/id_ed25519.pub
#```
#
#- 添加至[GitHub](https://github.com/settings/keys)
#```
#点击`New SSH key`
#粘贴公钥
#保存
#```
