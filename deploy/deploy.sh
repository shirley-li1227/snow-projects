#!/bin/sh
# 服务器侧发布脚本：复用 /tmp/sp 做 git fetch/reset，再增量同步到 /opt/snow-projects 并重建容器
# 用法（服务器上）：sh /opt/snow-projects/deploy/deploy.sh
set -eu

REPO_URL="https://gitee.com/moningmo/snow-projects.git"
BRANCH="main"
SRC="/tmp/sp"
DEST="/opt/snow-projects"
WEB_PORT="${WEB_PORT:-8090}"

start=$(date +%s)

echo "== 同步源码 =="
if [ -d "$SRC/.git" ]; then
  # 复用已有克隆：只拉增量，避免全量 clone 导致文件 mtime 全部变化
  git -C "$SRC" fetch --depth 1 origin "$BRANCH"
  git -C "$SRC" reset --hard FETCH_HEAD
else
  rm -rf "$SRC"
  git clone --depth 1 --branch "$BRANCH" "$REPO_URL" "$SRC"
fi
git -C "$SRC" log --oneline -1

echo "== 增量同步到 $DEST =="
mkdir -p "$DEST"
# --checksum：内容未变的文件不更新 mtime，Docker 的 npm ci 层才能命中缓存
# --exclude deploy/.env：保留服务器上的实际配置（rsync 不会删除被排除的文件）
rsync -a --checksum --delete --exclude '.git' --exclude 'deploy/.env' "$SRC/" "$DEST/"
echo "rsync_ok"

echo "== 重建容器 =="
docker compose -f "$DEST/deploy/compose.yaml" --env-file "$DEST/deploy/.env" up -d --build
docker compose -f "$DEST/deploy/compose.yaml" ps

echo "== 验证 =="
sleep 2
asset=$(curl -s "http://127.0.0.1:$WEB_PORT/" | grep -oE 'assets/index-[A-Za-z0-9_-]+\.js' | head -1 || true)
echo "page_asset=${asset:-none}"
echo "elapsed=$(( $(date +%s) - start ))s"
