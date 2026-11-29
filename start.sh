#!/bin/bash
# 启动 Aemeath 开发服务器（宝塔 PM2 用它拉起）
# 用法：bash /www/wwwroot/aemeath/start.sh

cd /www/wwwroot/aemeath || exit 1

# 把宝塔安装的 Node 22 加进 PATH（版本目录自动探测）
NODE_DIR=$(ls -d /www/server/nodejs/v22* 2>/dev/null | sort -V | tail -1)
if [ -n "$NODE_DIR" ]; then
	export PATH="$NODE_DIR/bin:$PATH"
fi

export NODE_ENV=development

echo "[start.sh] node: $(node -v 2>/dev/null)  pnpm: $(pnpm -v 2>/dev/null)"
echo "[start.sh] cwd: $(pwd)"

exec pnpm dev --host 0.0.0.0 --port 4321
