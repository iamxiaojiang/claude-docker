# 使用 Node.js LTS 版本
FROM node:20-bookworm-slim

# 1. 换源并安装基础依赖
RUN sed -i 's/deb.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list.d/debian.sources && \
    apt-get update && apt-get install -y \
    git \
    curl \
    ripgrep \
    fd-find \
    jq \
    && rm -rf /var/lib/apt/lists/*

# 2. 设置 NPM 镜像并安装 Claude Code
RUN npm config set registry https://registry.npmmirror.com && \
    npm install -g @anthropic-ai/claude-code

# 3. 设置工作目录
WORKDIR /workspace

# 启动命令
ENTRYPOINT ["claude"]