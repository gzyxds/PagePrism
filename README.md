<h1 align="center">PagePrism</h1>

<p align="center">  
  *PagePrism 是一个开源的网站与产品分析平台，帮助你洞察用户获取、行为路径、转化与留存。隐私优先，不使用 Cookie，支持自托管或云端部署。*  
</p>

---

## 🚀 快速开始

详细的入门指南请参考 [umami.is/docs](https://umami.is/docs/)。

---

## 💻 本地开发

### 环境要求

- Node.js 20.19+（推荐 22 LTS）
- PostgreSQL v12.14+
- pnpm 12.3.4

### 启动步骤

1. 安装依赖：

```bash
pnpm install
```

2. 在项目根目录创建 `.env` 文件，至少配置以下变量：

```bash
# PostgreSQL 数据库连接地址
DATABASE_URL=postgresql://username:mypassword@localhost:5432/mydb
# 应用加密密钥，生成命令：openssl rand -hex 32
APP_SECRET=random-string
```

3. 首次启动前初始化数据库与构建产物（会生成 Prisma Client、执行数据库迁移、建表并创建初始账号 **admin / admin123456**）：

```bash
pnpm run build
```

4. 启动本地开发服务器（支持热更新，默认地址 `http://localhost:3000`）：

```bash
pnpm run dev
```

### 常用命令说明

| 命令 | 实际执行 | 用途 |
|---|---|---|
| `pnpm run dev` | `dotenv run -q -- next dev --turbo` | 本地开发调试，支持热更新 |
| `pnpm run build` | 环境检查、数据库迁移与 Prisma Client 生成、tracker/recorder/geo/openapi/子包构建、`next build` | 生产构建，首次运行同时完成数据库初始化 |
| `pnpm run start` | `next start` | 启动生产服务，需先执行 `pnpm run build` |

> 注意：`pnpm run start` 启动的是生产构建产物，不能用于本地开发；日常开发请使用 `pnpm run dev`。

---

## 🛠 从源码安装

### 环境要求

- 一台安装 Node.js 20.19+ 的服务器（推荐使用 22 LTS）。
- PostgreSQL 数据库 v12.14 及以上版本。

### 获取源码并安装依赖

```bash
git clone https://github.com/gzyxds/PagePrism.git
cd PagePrism
pnpm install
```

### 配置项目

创建 `.env` 文件并填入以下内容：

```bash
# PostgreSQL 数据库连接地址，用于存储站点、用户、团队等业务数据以及采集到的分析事件
DATABASE_URL=connection-url
# 应用加密密钥，用于签发和校验登录会话、分享链接等令牌；生成命令：openssl rand -hex 32
APP_SECRET=random-string
```

连接地址格式如下：

```bash
postgresql://username:mypassword@localhost:5432/mydb
```

### 构建应用

```bash
pnpm run build
```

首次安装时，构建步骤会自动在数据库中创建数据表，并创建一个登录用户，用户名为 **admin**，密码为 **admin123456**。首次登录后系统会要求你修改密码。

### 启动应用

```bash
pnpm run start
```

默认情况下，应用会在 `http://localhost:3000` 启动。你需要通过 Web 服务器（如 Nginx）配置[反向代理](https://docs.nginx.com/nginx/admin-guide/web-server/reverse-proxy/)转发请求，或者修改[端口](https://nextjs.org/docs/api-reference/cli#production)让应用直接对外提供服务。

如需绑定 `.env` 文件中配置的 `HOSTNAME` 和 `PORT`，请使用 `pnpm run start:env` 启动。

---

## 🐳 使用 Docker 安装

PagePrism 提供 Docker 镜像和 Docker Compose 文件，便于快速部署。

Docker 镜像：

```bash
docker pull docker.umami.is/umami-software/umami:latest
```

Docker Compose（同时运行应用与 PostgreSQL 数据库）：

```bash
docker compose up -d
```

---

## 🔄 更新版本

如需获取最新功能，只需拉取代码、安装新依赖并重新构建：

```bash
git pull
pnpm install
pnpm build
```

如需更新 Docker 镜像，拉取新镜像并重建容器：

```bash
docker compose pull
docker compose up --force-recreate -d
```

---

##
