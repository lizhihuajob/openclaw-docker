# 使用Node.js 24官方镜像作为基础镜像
FROM node:24-bookworm

# 设置工作目录
WORKDIR /app

# 安装必要的系统依赖
RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# 设置npm镜像源（使用国内镜像加速）
RUN npm config set registry https://registry.npmmirror.com

# 安装最新版本的openclaw
RUN npm install -g openclaw@latest

# 创建openclaw配置目录
RUN mkdir -p /root/.openclaw

# 复制默认配置文件
COPY openclaw.json /root/.openclaw/openclaw.json
COPY .env.example /root/.openclaw/.env.example

# 复制配置管理web接口
COPY config-server /app/config-server

# 安装配置服务依赖
WORKDIR /app/config-server
RUN npm install

# 暴露端口
# 3000: openclaw默认端口
# 3001: 配置管理web接口
EXPOSE 3000 3001

# 设置工作目录
WORKDIR /app

# 复制启动脚本
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

# 设置启动命令
CMD ["/app/start.sh"]