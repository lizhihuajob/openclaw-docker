# OpenClaw Docker 使用手册

## 项目简介

本项目提供了一个开箱即用的OpenClaw Docker部署方案，包含以下特性：

- ✅ 使用最新版本的OpenClaw
- ✅ 预配置了推荐的默认设置
- ✅ 支持多种主流AI模型提供商
- ✅ 提供两种API密钥配置方式
- ✅ Docker Compose一键启动
- ✅ 数据持久化存储

## 前置要求

在使用本项目之前，请确保您的系统已安装以下软件：

- Docker (版本 20.10.0+)
- Docker Compose (版本 2.0.0+)

## 快速开始

### 1. 克隆或下载项目

将项目文件下载到您的本地机器：

```bash
cd openclaw-docker
```

### 2. 配置API密钥（首次使用）

您可以通过以下两种方式之一配置API密钥：

#### 方式一：配置文件（推荐）

1. 复制环境变量示例文件：

```bash
cp .env.example .env
```

2. 编辑 `.env` 文件，填入您的API密钥：

```bash
nano .env
# 或使用您喜欢的编辑器
```

至少需要配置一个模型的API密钥。推荐配置OpenAI API Key：

```env
OPENAI_API_KEY=sk-your-openai-api-key-here
```

#### 方式二：Web界面

启动容器后，通过Web界面配置（详情见下文）。

### 3. 启动服务

使用Docker Compose一键启动：

```bash
docker-compose up -d
```

首次启动会自动构建Docker镜像，可能需要几分钟时间。

### 4. 验证服务状态

检查容器运行状态：

```bash
docker-compose ps
```

查看日志输出：

```bash
docker-compose logs -f
```

## 访问服务

启动成功后，您可以通过以下地址访问服务：

| 服务 | 地址 | 说明 |
|------|------|------|
| OpenClaw Web界面 | http://localhost:3000 | OpenClaw主界面 |
| 配置管理界面 | http://localhost:3001 | API密钥配置界面 |

## 配置API密钥

### 方式一：配置文件

1. 编辑 `.env` 文件
2. 填入您的API密钥
3. 重启容器使配置生效

```bash
docker-compose restart
```

### 方式二：Web界面（动态配置）

1. 启动容器
2. 访问 http://localhost:3001
3. 在表单中填入您的API密钥
4. 点击"保存配置"
5. 重启容器使配置生效

```bash
docker-compose restart
```

## 支持的模型提供商

本配置支持以下主流AI模型提供商：

### OpenAI (推荐)

- **默认模型**: GPT-4o
- **备用模型**: GPT-4o Mini
- **API Key获取地址**: https://platform.openai.com/api-keys

配置示例：
```env
OPENAI_API_KEY=sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

### Anthropic (Claude)

- **默认模型**: Claude Sonnet 4.5
- **API Key获取地址**: https://console.anthropic.com/

配置示例：
```env
ANTHROPIC_API_KEY=sk-ant-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

### Google Gemini

- **默认模型**: Gemini 2.0 Flash
- **API Key获取地址**: https://aistudio.google.com/app/apikey

配置示例：
```env
GEMINI_API_KEY=AIzaSyxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

### Kimi (Moonshot)

- **默认模型**: Kimi K2.5 Coding, Moonshot V1 8K
- **API Key获取地址**: https://platform.moonshot.cn/console/api-keys

配置示例：
```env
KIMI_API_KEY=sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

## 可选配置

### Web搜索API密钥

如果需要使用Web搜索功能，可以配置以下API密钥：

#### Brave Search
```env
BRAVE_API_KEY=your-brave-api-key-here
```
获取地址: https://brave.com/search/api

#### Perplexity
```env
PERPLEXITY_API_KEY=your-perplexity-api-key-here
```
获取地址: https://www.perplexity.ai/settings/api

#### Tavily
```env
TAVILY_API_KEY=your-tavily-api-key-here
```
获取地址: https://tavily.com/

#### Firecrawl
```env
FIRECRAWL_API_KEY=your-firecrawl-api-key-here
```
获取地址: https://www.firecrawl.dev/

### 服务端口配置

如需修改默认端口，可以在 `.env` 文件中配置：

```env
# OpenClaw Gateway端口
OPENCLAW_PORT=3000

# 配置管理界面端口
CONFIG_PORT=3001
```

## 数据持久化

本项目使用Docker Volume进行数据持久化，确保配置和数据不会因容器重启而丢失：

| 数据卷 | 容器内路径 | 说明 |
|--------|-----------|------|
| openclaw-data | /root/.openclaw | OpenClaw配置和数据 |
| ./data | /data | 共享数据目录（可选） |

### 备份数据

```bash
# 创建数据备份
docker run --rm --volumes-from openclaw -v $(pwd)/backup:/backup ubuntu tar cvf /backup/openclaw-backup.tar /root/.openclaw
```

### 恢复数据

```bash
# 从备份恢复
docker run --rm --volumes-from openclaw -v $(pwd)/backup:/backup ubuntu tar xvf /backup/openclaw-backup.tar -C /
```

## 常用命令

### 启动服务
```bash
docker-compose up -d
```

### 停止服务
```bash
docker-compose down
```

### 重启服务
```bash
docker-compose restart
```

### 查看日志
```bash
# 查看所有日志
docker-compose logs

# 实时查看日志
docker-compose logs -f

# 查看最近100行日志
docker-compose logs --tail=100
```

### 进入容器
```bash
docker-compose exec openclaw bash
```

### 重新构建镜像
```bash
docker-compose build --no-cache
```

### 更新到最新版本
```bash
# 拉取最新代码（如果使用git）
git pull

# 重新构建镜像
docker-compose build --no-cache

# 重启服务
docker-compose up -d
```

## 高级配置

### 修改默认模型

如需修改默认使用的模型，可以编辑 `openclaw.json` 文件中的 `agents.defaults.model.primary` 字段：

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "anthropic/claude-sonnet-4-5",
        "fallbacks": ["openai/gpt-4o", "google/gemini-2.0-flash"]
      }
    }
  }
}
```

### 自定义配置文件

如果需要完全自定义配置，可以将您的 `openclaw.json` 文件挂载到容器：

修改 `docker-compose.yml` 中的 volumes 部分：

```yaml
volumes:
  - ./my-openclaw.json:/root/.openclaw/openclaw.json:ro
  - openclaw-data:/root/.openclaw
  - ./data:/data
```

## 常见问题

### Q1: 容器启动后无法访问OpenClaw界面？

A: 请检查以下几点：
1. 确认容器正在运行：`docker-compose ps`
2. 检查端口是否被占用：`netstat -tulpn | grep -E '3000|3001'`
3. 查看日志输出：`docker-compose logs`
4. 确认防火墙已开放相关端口

### Q2: 如何验证API密钥是否正确配置？

A: 可以通过以下方式验证：
1. 访问配置管理界面 http://localhost:3001
2. 查看"已配置模型"部分
3. 或者进入容器执行：`docker-compose exec openclaw openclaw doctor`

### Q3: 配置API密钥后为什么需要重启容器？

A: OpenClaw在启动时加载环境变量，修改配置后需要重启才能使新的API密钥生效。未来版本可能支持热重载配置。

### Q4: 如何切换使用不同的模型？

A: 可以通过以下方式：
1. 配置多个模型提供商的API密钥
2. 修改 `openclaw.json` 中的默认模型设置
3. 或者在使用OpenClaw时通过命令指定模型

### Q5: 数据存储在哪里？如何备份？

A: 
- 配置和数据存储在Docker Volume `openclaw-data` 中
- 可以使用 `docker volume inspect openclaw-data` 查看实际路径
- 参考"数据持久化"章节中的备份和恢复方法

### Q6: 如何更新OpenClaw到最新版本？

A:
1. 停止当前服务：`docker-compose down`
2. 重新构建镜像（会自动拉取最新版本）：`docker-compose build --no-cache`
3. 重新启动：`docker-compose up -d`

### Q7: 可以同时配置多个模型提供商吗？

A: 可以！您可以同时配置多个模型提供商的API密钥。OpenClaw会：
- 默认使用 `openai/gpt-4o`
- 如果OpenAI不可用，会自动使用备用模型
- 您也可以在使用时手动指定模型

### Q8: API密钥安全吗？

A: 是的，API密钥：
- 仅存储在本地Docker Volume中
- 不会发送到任何第三方服务器
- 仅在调用AI模型API时使用
- Web界面中显示的API密钥会自动掩码处理（仅显示最后4位）

## 性能优化建议

### 资源限制

如果需要限制容器的资源使用，可以在 `docker-compose.yml` 中添加资源限制：

```yaml
services:
  openclaw:
    # ... 其他配置 ...
    deploy:
      resources:
        limits:
          cpus: '2.0'
          memory: 4G
        reservations:
          cpus: '0.5'
          memory: 1G
```

### 使用国内镜像

如果您在中国大陆，可以配置Docker使用国内镜像加速：

1. 编辑 `/etc/docker/daemon.json`：

```json
{
  "registry-mirrors": [
    "https://docker.1ms.run",
    "https://docker.xuanyuan.me"
  ]
}
```

2. 重启Docker服务：

```bash
sudo systemctl restart docker
```

### npm镜像配置

在构建镜像时，可以配置npm使用国内镜像：

修改 `Dockerfile`，在npm安装命令前添加：

```dockerfile
RUN npm config set registry https://registry.npmmirror.com
```

## 故障排除

### 查看详细日志

```bash
# 查看OpenClaw详细日志
docker-compose exec openclaw openclaw doctor

# 查看所有日志（包括构建阶段）
docker-compose up --build
```

### 重置配置

如果配置出现问题，可以重置配置：

```bash
# 停止服务
docker-compose down

# 删除数据卷（警告：这会删除所有配置和数据）
docker volume rm openclaw-docker_openclaw-data

# 重新启动
docker-compose up -d
```

### 网络问题排查

```bash
# 检查容器网络
docker network inspect openclaw-docker_openclaw-network

# 测试容器内网络连接
docker-compose exec openclaw curl -I https://api.openai.com
```

## 技术支持

如果您在使用过程中遇到问题：

1. 查阅OpenClaw官方文档：https://docs.openclaw.ai/
2. 查看GitHub Issues：https://github.com/openclaw/openclaw/issues
3. 检查本手册的"常见问题"章节

## 更新日志

### v1.0.0 (2026-04-22)
- 初始版本发布
- 支持Docker Compose一键部署
- 提供Web配置界面
- 预配置多种模型提供商
- 数据持久化存储

## 许可证

本项目遵循MIT许可证。OpenClaw本身的许可证请参考官方项目。

---

**享受使用OpenClaw！** 🦞
