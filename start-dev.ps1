<#
  一键启动 Aemeath
  用法：
    .\start-dev.cmd              启动开发服务器（http://localhost:4321）
    .\start-dev.cmd -Build       生产构建，产物在 dist\
    .\start-dev.cmd -Studio      本地文章编辑器（http://localhost:4323）
    .\start-dev.cmd -Check       只检查环境，不启动
#>
[CmdletBinding()]
param(
	[switch]$Build,
	[switch]$Studio,
	[switch]$Validate,
	[switch]$Check
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

# ── 1. 找 Node：优先用系统安装的，没有就用 DSH 自带的 ──────────────
$bundledNodeBin = 'D:\DSH\Data\dsh-runtimes\dsh-primary-runtime\dependencies\node\bin'
$shimDir = 'D:\DSH\Workspaces\WebsiteDesign\_tools'

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
	if (Test-Path (Join-Path $bundledNodeBin 'node.exe')) {
		$env:PATH = "$bundledNodeBin;$env:PATH"
	} else {
		Write-Host '✗ 找不到 Node.js。请先安装 Node 22 LTS：https://nodejs.org/zh-cn' -ForegroundColor Red
		exit 1
	}
}

# ── 2. pnpm：系统没有就用 _tools 里的包装脚本 ────────────────────
if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
	$env:PATH = "$shimDir;$env:PATH"
}
if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
	Write-Host '✗ 找不到 pnpm。请先执行：corepack enable' -ForegroundColor Red
	exit 1
}

# ── 3. 本地代理（拉字体/依赖需要；没开也不影响启动）────────────────
foreach ($port in 7877, 7890, 10809) {
	if (Test-NetConnection 127.0.0.1 -Port $port -InformationLevel Quiet -WarningAction SilentlyContinue) {
		$env:HTTP_PROXY = "http://127.0.0.1:$port"
		$env:HTTPS_PROXY = "http://127.0.0.1:$port"
		$env:NODE_USE_ENV_PROXY = '1'
		break
	}
}

# 这份副本的 node_modules 是 hoisted 布局，保持一致的安装策略
$env:npm_config_node_linker = 'hoisted'

# ── 4. 执行 ────────────────────────────────────────────────────
Write-Host ''
Write-Host "  目录  $root"
Write-Host "  node  $((node -v))"
Write-Host "  pnpm  $((pnpm -v))"
Write-Host ''

if ($Check) {
	foreach ($port in 4321, 4323) {
		$busy = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue
		if ($busy) { Write-Host "  ⚠ 端口 $port 已被占用" -ForegroundColor Yellow }
		else { Write-Host "  ✓ 端口 $port 空闲" -ForegroundColor Green }
	}
	Write-Host '  ✓ 环境检查完成（未启动）' -ForegroundColor Green
	exit 0
}

if ($Validate) {
	Write-Host '  检查配置与类型（TypeScript）…' -ForegroundColor Cyan
	Write-Host ''
	pnpm type-check
	$checkExit = $LASTEXITCODE
	if ($checkExit -eq 0) {
		Write-Host ''
		Write-Host '  ✓ 检查通过，配置和类型没问题' -ForegroundColor Green
	} else {
		Write-Host ''
		Write-Host '  ✗ 有问题，按上面的「文件:行」去改' -ForegroundColor Red
	}
	exit $checkExit
}

if ($Build) {
	Write-Host '  开始生产构建…' -ForegroundColor Cyan
	pnpm build
	exit $LASTEXITCODE
}

if ($Studio) {
	Write-Host '  启动本地文章编辑器：http://localhost:4323' -ForegroundColor Cyan
	Write-Host '  按 Ctrl+C 停止' -ForegroundColor DarkGray
	Write-Host ''
	# 直接跑脚本，不经过 pnpm 转手（少一层，更稳）
	node scripts/post-studio.js
	exit $LASTEXITCODE
}

if (-not (Test-Path (Join-Path $root 'node_modules'))) {
	Write-Host '  首次运行，正在安装依赖（约 1–3 分钟）…' -ForegroundColor Cyan
	pnpm install --config.node-linker=hoisted
}

Write-Host '  启动开发服务器：http://localhost:4321' -ForegroundColor Cyan
Write-Host '  按 Ctrl+C 停止' -ForegroundColor DarkGray
Write-Host ''
pnpm dev
