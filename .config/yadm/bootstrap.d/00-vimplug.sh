#!/bin/bash
# ABOUTME: 安装 vim-plug 插件管理器并执行插件安装/更新
# ABOUTME: 检查 vim 是否存在，下载 plug.vim，执行 PlugUpdate 和 PlugClean

set -euo pipefail

if ! command -v vim >/dev/null 2>&1; then
    exit 0
fi

# 按 vim 的查找顺序定位生效的 vimrc
for VIMRC in "${XDG_CONFIG_HOME:-$HOME/.config}/vim/vimrc" "$HOME/.vim/vimrc" "$HOME/.vimrc"; do
    [[ -f "$VIMRC" ]] && break
done

if [[ ! -f "$VIMRC" ]] || ! grep -q 'plug#begin' "$VIMRC"; then
    echo "当前 vimrc 未使用 vim-plug，跳过。"
    exit 0
fi

VIM_AUTOLOAD_DIR="${XDG_DATA_HOME:-$HOME/.vim/autoload}"
VIM_PLUG_FILE="$VIM_AUTOLOAD_DIR/plug.vim"

if [[ ! -f "$VIM_PLUG_FILE" ]]; then
    echo "正在安装 vim-plug..."
    curl -fsSLo "$VIM_PLUG_FILE" --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

echo "正在 Bootstrap Vim..."
vim '+PlugUpdate' '+PlugClean!' '+qall'