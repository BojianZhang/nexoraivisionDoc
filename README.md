# Nexoraivision 文档站

[![Made with Nuxt UI](https://img.shields.io/badge/Made%20with-Nuxt%20UI-00DC82?logo=nuxt&labelColor=020420)](https://ui.nuxt.com)
[![Powered by Nuxt Content](https://img.shields.io/badge/Powered%20by-Nuxt%20Content-00DC82?logo=nuxt&labelColor=020420)](https://content.nuxt.com)

**Nexoraivision** 系列产品的完整官方文档站。涵盖 API 中转、Codex 中转、Claude Code 中转、Gemini 中转、公益站（C 端 Web 产品）等所有产品的接入指南、使用教程、最佳实践、常见问题。

- 🌐 在线访问：[https://www.nexoraivision.com](https://www.nexoraivision.com)
- 🛠 API 控制台：[https://nexor.nexoraivision.com](https://nexor.nexoraivision.com)
- 📦 源代码：[github.com/BojianZhang/nexoraivisionDoc](https://github.com/BojianZhang/nexoraivisionDoc)

---

## ✨ 功能特性

- 🎯 **5 大产品文档**：公益站 / API 中转 / Codex 中转 / Claude Code 中转 / Gemini 中转
- 📚 **55+ 页内容**：涵盖注册、配置、密钥管理、CC-Switch、SDK 接入、Skills、自动审批、图像生成等
- 🖼 **40+ 张实拍截图**：每个功能模块都配真实控制台截图
- 💬 **右下角悬浮客服**：邮箱 / 微信 / Telegram 全渠道直达
- 🌗 **明暗主题** + 全局搜索（`Cmd/Ctrl + K`）
- 🚀 **Markdown + MDC**：用 Markdown 写文档，扩展 Vue 组件能力
- 🎨 **绿色品牌主题** + 卡片渐变、入场动画

## 🏗 技术栈

| 层 | 技术 |
| --- | --- |
| 框架 | [Nuxt 4](https://nuxt.com) |
| UI | [Nuxt UI v4](https://ui.nuxt.com) |
| 内容 | [Nuxt Content v3](https://content.nuxt.com)（含 MDC 语法） |
| 样式 | [Tailwind CSS v4](https://tailwindcss.com) |
| 图标 | Lucide / Simple Icons |
| SEO | nuxt-og-image |
| 包管理 | pnpm 10.x |

## 📂 目录结构

```
docs/
├── app/                            # Nuxt 应用代码
│   ├── app.config.ts               # 全局 UI 配置（主题、导航、UI slots 覆盖）
│   ├── app.vue                     # 根布局
│   ├── components/
│   │   ├── AppHeader.vue           # 顶部导航
│   │   ├── AppLogo.vue             # Logo
│   │   ├── FloatingContact.vue     # 右下角悬浮客服
│   │   └── ...
│   ├── pages/
│   │   ├── index.vue               # 首页（用 landing 集合）
│   │   └── [...slug].vue           # 通用文档页（用 docs 集合）
│   ├── layouts/
│   └── assets/css/main.css         # 全局样式（卡片渐变、动画）
│
├── content/                        # 所有 Markdown 文档
│   ├── index.md                    # 首页内容
│   ├── contact.md                  # 联系客服页
│   ├── 1.gongyi/                   # 公益站（8 页）
│   ├── 2.api/                      # API 中转（13 页）
│   ├── 3.codex/                    # Codex 中转（17 页）
│   ├── 4.claude-code/              # Claude Code 中转（14 页）
│   └── 5.gemini/                   # Gemini 中转（3 页）
│
├── public/
│   ├── brand/                      # 品牌图（logo）
│   ├── favicon.ico / favicon.png
│   └── images/                     # 文档配图
│       ├── api/                    # 控制台流程 13 图
│       ├── cc-switch/              # CC-Switch UI（claude-code + codex）
│       ├── claude-app/             # Claude Desktop 配置 5 图
│       ├── contact/                # 客服二维码
│       └── gongyi/                 # 公益站 Web 端 6 图
│
├── content.config.ts               # 内容集合定义（landing + docs）
├── nuxt.config.ts                  # Nuxt 配置
└── package.json
```

---

## 🚀 快速开始（开发模式）

### 1. 安装依赖

```bash
pnpm install
```

如果没有 pnpm：

```bash
npm install -g pnpm@10
```

### 2. 启动开发服务器

```bash
pnpm dev
```

默认在 [http://localhost:3000](http://localhost:3000) 启动。**Windows 用户**如果遇到 IPv6 连不上，用：

```bash
pnpm dev --host 127.0.0.1 --port 3000
```

### 3. 热重载

修改 `content/` 下任意 `.md` 文件、`app/` 下任意 `.vue` / `.ts` 文件，浏览器**自动刷新**显示。

---

## 📦 生产构建

### 1. 构建

```bash
pnpm build
```

构建产物在 `.output/` 目录（约 30-50 MB）。

### 2. 本地预览生产构建

```bash
pnpm preview
```

### 3. 启动 production 服务

```bash
node .output/server/index.mjs
```

默认监听 `0.0.0.0:3000`，可通过环境变量调整：

```bash
HOST=0.0.0.0 PORT=8080 node .output/server/index.mjs
```

---

## 🔧 守护进程启动（重点）

文档站需要长期在线，**强烈推荐用 PM2 守护**。仓库已经配好 `ecosystem.config.cjs` 和跨平台启停脚本：

### 极速启动（一键脚本）

```bash
# Linux / macOS — 自动 build + 启动（PM2 优先，没装就 nohup）
bash scripts/start.sh --build
bash scripts/stop.sh

# Windows PowerShell — 同上
./scripts/start.ps1 -Build
./scripts/stop.ps1
```

或者直接用 pnpm 脚本：

```bash
pnpm pm2:start      # 首次启动
pnpm pm2:reload     # 零停机重载（更新后用）
pnpm pm2:logs       # 实时日志
pnpm pm2:status     # 进程状态
pnpm pm2:stop       # 停止
```

下面是 5 种部署方式的详细说明（按推荐度排）：

### 方式 A：PM2（推荐，跨平台 ⭐）

#### 安装 PM2

```bash
npm install -g pm2
```

#### 启动 / 守护

```bash
# 1. 先构建生产版本（首次必须）
pnpm build

# 2. 用 PM2 启动（读 ecosystem.config.cjs）
pm2 start ecosystem.config.cjs

# 3. 查看运行状态
pm2 status

# 4. 保存进程列表 + 设置开机自启
pm2 save
pm2 startup            # 按提示复制命令执行（仅 Linux/macOS）
```

#### 常用命令

```bash
pm2 logs nexoraivision-docs       # 看实时日志
pm2 restart nexoraivision-docs    # 重启
pm2 reload nexoraivision-docs     # 零停机重启（推荐）
pm2 stop nexoraivision-docs       # 停止
pm2 delete nexoraivision-docs     # 从 PM2 列表删除
pm2 monit                         # 实时监控（CPU / 内存）
```

#### 更新文档后

```bash
git pull
pnpm install
pnpm build
pm2 reload nexoraivision-docs     # 零停机生效
```

---

### 方式 B：nohup（Linux/macOS 简单版）

不想装 PM2，单纯后台运行：

```bash
# 启动
pnpm build
nohup node .output/server/index.mjs > app.log 2>&1 &
echo $! > app.pid

# 看日志
tail -f app.log

# 停止
kill $(cat app.pid) && rm app.pid
```

---

### 方式 C：systemd（Linux 服务器最规范）

创建 `/etc/systemd/system/nexoraivision-docs.service`：

```ini
[Unit]
Description=Nexoraivision Docs
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/opt/nexoraivisionDoc
Environment=NODE_ENV=production
Environment=HOST=127.0.0.1
Environment=PORT=3000
ExecStart=/usr/bin/node /opt/nexoraivisionDoc/.output/server/index.mjs
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

启用：

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now nexoraivision-docs
sudo systemctl status nexoraivision-docs    # 看状态
sudo journalctl -u nexoraivision-docs -f    # 看日志
```

---

### 方式 D：Windows 服务（NSSM）

```powershell
# 1. 下载 NSSM: https://nssm.cc/download
# 2. 注册服务
nssm install NexoraivisionDocs
#   Path:        C:\Program Files\nodejs\node.exe
#   Startup dir: D:\project\docs
#   Arguments:   D:\project\docs\.output\server\index.mjs

# 3. 启动
nssm start NexoraivisionDocs

# 4. 停止 / 卸载
nssm stop NexoraivisionDocs
nssm remove NexoraivisionDocs confirm
```

---

### 方式 E：Docker（生产部署最佳实践）

项目可以容器化。Dockerfile 示例（按需创建）：

```dockerfile
FROM node:22-alpine AS builder
WORKDIR /app
COPY package.json pnpm-lock.yaml ./
RUN npm install -g pnpm@10 && pnpm install --frozen-lockfile
COPY . .
RUN pnpm build

FROM node:22-alpine
WORKDIR /app
COPY --from=builder /app/.output .output
ENV HOST=0.0.0.0 PORT=3000
EXPOSE 3000
CMD ["node", ".output/server/index.mjs"]
```

```bash
docker build -t nexoraivision-docs .
docker run -d --name docs -p 3000:3000 --restart unless-stopped nexoraivision-docs
```

---

## 📝 内容维护

### 新增一篇文档

1. 在 `content/<分类目录>/` 下新建 `.md` 文件，文件名带数字前缀决定侧边栏顺序：

   ```
   content/3.codex/18.my-new-page.md
   ```

2. 文件顶部加 frontmatter：

   ```markdown
   ---
   title: 我的新页面
   description: 一句话描述（也用作 SEO）
   navigation:
     icon: i-lucide-file-text
   ---

   # 内容写这里
   ```

3. 保存即生效（开发服务器自动 reload，无需重启）。

### 新增图片

把图片扔到 `public/images/<分类>/`，markdown 里引用：

```markdown
![alt text](/images/codex/new-screenshot.png)
```

### MDC 扩展语法

Markdown 里可以用 Vue 组件，如卡片网格：

```markdown
::card-group{class="lg:grid-cols-2 gap-4"}
  :::card
  ---
  icon: i-lucide-zap
  title: 卡片标题
  to: /some/page
  ---
  卡片内容
  :::
::
```

完整 MDC 语法见 [Nuxt Content 文档](https://content.nuxt.com/usage/markdown)。

### 调整导航顺序

文件名前缀数字小的排前面。如果要插队，**重命名其他文件**留出号段：

```bash
# 从 14 插到 6
mv 14.foo.md 6.foo.md
mv 6.bar.md 7.bar.md
mv 7.baz.md 8.baz.md
# ... 后面所有依次 +1
```

---

## 🔗 同步上游模板更新

仓库基于 Nuxt UI Docs Template。上游修复或新组件可以拉过来：

```bash
git fetch upstream
git merge upstream/main
# 或 rebase：git rebase upstream/main
```

remote 现状：

```
origin    https://github.com/BojianZhang/nexoraivisionDoc.git   (你自己的仓库)
upstream  https://github.com/nuxt-ui-templates/docs.git         (Nuxt 模板源)
```

---

## 🩺 常用排错

### pnpm 启动失败 `command not found`

```bash
npm install -g pnpm@10
```

### 端口被占用

```bash
# Linux/macOS
lsof -i :3000
kill <PID>

# Windows
netstat -ano | findstr ":3000"
taskkill /F /PID <PID>
```

### Windows 上 curl 连不上 `localhost`

Nuxt 默认绑 IPv6 (`[::1]`)。用 `--host 127.0.0.1`：

```bash
pnpm dev --host 127.0.0.1 --port 3000
```

### `.data/content/contents.sqlite` 异常

```bash
rm -rf .data .nuxt
pnpm dev
```

### 改了内容刷新页面没生效

```bash
rm -rf .data .nuxt .output
pnpm install
pnpm dev
```

---

## 📜 可用脚本

| 命令 | 作用 |
| --- | --- |
| `pnpm dev` | 启动开发服务器（热重载） |
| `pnpm build` | 生产构建（产物 → `.output/`） |
| `pnpm preview` | 本地预览生产构建 |
| `pnpm start` | 直接 `node .output/server/index.mjs` |
| `pnpm lint` | ESLint 检查 |
| `pnpm typecheck` | TypeScript 类型检查 |
| `pnpm pm2:start` | PM2 守护启动 |
| `pnpm pm2:reload` | 零停机重启 |
| `pnpm pm2:logs` | 查看日志 |
| `pnpm pm2:status` | 查看进程状态 |
| `pnpm pm2:stop` | 停止进程 |
| `bash scripts/start.sh --build` | Linux/macOS 一键 build + 启动 |
| `./scripts/start.ps1 -Build` | Windows 一键 build + 启动 |

---

## 📞 联系方式

| 渠道 | 地址 |
| --- | --- |
| 邮箱 | [zijiantty@gmail.com](mailto:zijiantty@gmail.com) |
| 微信 | Barrows / 奕剑 |
| Telegram | [@ZIJIANTTY](https://t.me/ZIJIANTTY) |

详细联系方式（含二维码）：[https://www.nexoraivision.com/contact](https://www.nexoraivision.com/contact)

## 📄 License

[MIT](./LICENSE)
