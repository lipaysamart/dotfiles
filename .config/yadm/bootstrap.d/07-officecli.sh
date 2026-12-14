#!/bin/bash
# ABOUTME: 安装 officecli - AI-friendly Office 文档 (.docx/.xlsx/.pptx) 处理 CLI
# ABOUTME: 仅在 macOS (Darwin) 上安装，Linux 环境自动跳过

set -euo pipefail

: "${GREEN:=\033[0;32m}"
: "${BLUE:=\033[0;34m}"
: "${RED:=\033[0;31m}"
: "${NC:=\033[0m}"

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_skip() { echo -e "${BLUE}[SKIP]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1" >&2; }

check_command() { command -v "$1" >/dev/null 2>&1; }

main() {
    local os
    os=$(uname -s)

    if [[ "$os" != "Darwin" ]]; then
        log_skip "officecli 仅在 macOS 上安装，当前系统为 $os，跳过。"
        exit 0
    fi

    if check_command officecli; then
        log_skip "officecli 已安装 ($(officecli --version 2>/dev/null || echo 'unknown'))"
        exit 0
    fi

    if ! check_command curl; then
        log_error "未找到 curl，无法安装 officecli"
        exit 1
    fi

    log_info "开始安装 officecli..."
    curl -fsSL https://d.officecli.ai/install.sh | bash

    if check_command officecli; then
        log_info "officecli 安装成功 ($(officecli --version 2>/dev/null || echo 'ok'))"
    else
        log_info "officecli 安装脚本已完成，请重新打开终端或刷新 PATH 后使用"
    fi
}

main "$@"
