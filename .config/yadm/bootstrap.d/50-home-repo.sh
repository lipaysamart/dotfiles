#!/bin/bash
# ABOUTME: 同步个人 Home Repo (~/home-repo) - 多仓库 AI Agent 入口与共享 skills
# ABOUTME: 独立于 dotfiles 的私有仓库 (方案 A)，支持幂等克隆与快速校验

set -euo pipefail

: "${GREEN:=\033[0;32m}"
: "${BLUE:=\033[0;34m}"
: "${YELLOW:=\033[0;33m}"
: "${RED:=\033[0;31m}"
: "${NC:=\033[0m}"

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_skip() { echo -e "${BLUE}[SKIP]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1" >&2; }

HOME_REPO_DIR="${HOME_REPO_DIR:-$HOME/home-repo}"
HOME_REPO_REMOTE="${HOME_REPO_REMOTE:-git@github.com:lipaysamart/home-repo.git}"

main() {
    if [[ -d "$HOME_REPO_DIR/.git" ]]; then
        log_skip "Home Repo 已存在: $HOME_REPO_DIR"
        return 0
    fi

    if ! command -v git >/dev/null 2>&1; then
        log_error "未找到 git，无法克隆 Home Repo"
        return 1
    fi

    if [[ -e "$HOME_REPO_DIR" ]]; then
        log_warn "$HOME_REPO_DIR 已存在但不是 Git 仓库，跳过自动克隆"
        return 0
    fi

    log_info "尝试从 $HOME_REPO_REMOTE 克隆 Home Repo 到 $HOME_REPO_DIR..."
    if git clone "$HOME_REPO_REMOTE" "$HOME_REPO_DIR"; then
        log_info "Home Repo 克隆完成: $HOME_REPO_DIR"
    else
        log_warn "克隆失败（可能尚未推送私有远端或未配置 SSH 密钥），可稍后手动执行:"
        echo -e "  ${BLUE}git clone $HOME_REPO_REMOTE $HOME_REPO_DIR${NC}"
    fi
}

main "$@"
