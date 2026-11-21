# snow-projects · 个人作品集站点

单页作品集：按分类展示项目（个人工具 / Agents / AI 应用 / 全栈应用 / 小程序），含技能栈、关于、联系方式。

- **前端**：React 19 + TypeScript + Vite + Tailwind CSS
- **国际化**：i18next（中/英切换）
- **主题**：浅色 / 深色切换
- **部署**：nginx 托管静态产物，Docker Compose 跑在阿里云轻量应用服务器

数据全部是本地静态内容（`src/data/projects.ts`、`src/data/skills.ts`），站点不依赖任何后端接口。

## 本地开发

```bash
npm install
npm run dev        # 默认 http://127.0.0.1:5173
```

其他脚本：

```bash
npm run build      # tsc + vite build，产物在 dist/
npm run preview    # 本地预览构建产物
npm run lint       # ESLint
```

## 目录结构

- `src/components/`：页面区块（Hero / About / Projects / Contact / Footer / Header）
- `src/data/`：项目与技能数据
- `src/i18n/`：中英文文案
- `src/hooks/`：语言、主题
- `deploy/`：Dockerfile + nginx 配置 + compose 编排

## 部署（阿里云轻量 + Docker Compose）

```bash
cp deploy/.env.example deploy/.env      # 改 WEB_PORT / NPM_REGISTRY
docker compose -f deploy/compose.yaml --env-file deploy/.env up -d --build
curl -s -o /dev/null -w "%{http_code}\n" localhost:8090/
```

- **构建**：镜像内多阶段构建（`node:22-slim` 打产物 → `nginx:1.27-alpine` 托管），无需在服务器装 Node
- **端口**：宿主 `${WEB_PORT:-8090}` → 容器 80；端口改过要在控制台防火墙同步放行
- **缓存**：带 hash 的静态资源缓存 7 天，`index.html` 不缓存，更新后刷新即生效
- **资源**：容器内存上限 96MB，实测常驻十几 MB

## 访问统计（可选）

默认关闭。需要时把 `deploy/.env` 里的 `VITE_*` 变量填好再构建（见 `.env.example`），支持 Plausible 与 Umami。
