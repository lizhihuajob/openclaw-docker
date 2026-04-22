#!/bin/bash

# OpenClaw Docker 启动脚本

set -e

echo "=========================================="
echo "  OpenClaw Docker 启动中..."
echo "=========================================="

# 检查.env文件是否存在，如果不存在则从.env.example复制
if [ ! -f /root/.openclaw/.env ]; then
    if [ -f /root/.openclaw/.env.example ]; then
        echo "配置文件不存在，正在从示例文件复制..."
        cp /root/.openclaw/.env.example /root/.openclaw/.env
        echo "已创建默认配置文件: /root/.openclaw/.env"
    else
        echo "警告: 未找到配置文件示例，将使用空配置"
    fi
fi

# 加载环境变量
if [ -f /root/.openclaw/.env ]; then
    echo "正在加载环境变量..."
    export $(grep -v '^#' /root/.openclaw/.env | xargs)
fi

# 创建工作目录
mkdir -p /root/.openclaw/workspace

# 启动配置服务
echo "正在启动配置服务..."
cd /app/config-server
npm start &
CONFIG_PID=$!

# 等待配置服务启动
sleep 2

echo "=========================================="
echo "  配置服务已启动"
echo "  Web界面: http://localhost:3001"
echo "=========================================="

# 启动OpenClaw网关
echo "正在启动OpenClaw网关..."

# 检查是否配置了API密钥
if [ -z "$OPENAI_API_KEY" ] && [ -z "$ANTHROPIC_API_KEY" ] && [ -z "$GEMINI_API_KEY" ] && [ -z "$KIMI_API_KEY" ]; then
    echo "=========================================="
    echo "  警告: 未配置任何模型API密钥"
    echo "  请通过以下方式配置:"
    echo "  1. 编辑 /root/.openclaw/.env 文件"
    echo "  2. 或访问 Web界面: http://localhost:3001"
    echo "=========================================="
fi

# 启动OpenClaw
echo "OpenClaw 网关端口: ${OPENCLAW_PORT:-3000}"
echo "配置服务端口: ${CONFIG_PORT:-3001}"
echo ""
echo "正在启动OpenClaw..."

# 运行openclaw gateway
cd /app
exec openclaw gateway --port ${OPENCLAW_PORT:-3000} --host 0.0.0.0

# 等待所有进程
wait $CONFIG_PID