#!/bin/bash

# --- 配置区 ---
PROXY_URL="http://host.docker.internal:10900"  # 请根据你的代理端口修改

# --- 动态获取参数 ---
CURRENT_DIR_NAME=$(basename "$(pwd)")
CURRENT_TIME=$(date +%s)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# 导出环境变量供 Compose 使用
export PROJECT_PATH="$(pwd)"
export CLAUDE_IMAGE_NAME="claude" 
export CLAUDE_CONTAINER_NAME="claude-${CURRENT_DIR_NAME}-${CURRENT_TIME}"
export HTTP_PROXY="$PROXY_URL"
export HTTPS_PROXY="$PROXY_URL"

# 执行启动
# 使用 run --rm 确保退出后自动清理容器进程
docker compose -f "${SCRIPT_DIR}/docker/docker-compose.yml" run --rm --name "${CLAUDE_CONTAINER_NAME}" claude "$@"