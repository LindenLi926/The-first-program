# 在当前 PowerShell 会话里启用 Node + pnpm
# 用法：  . .\activate.ps1
# 之后 README 里的命令可以原样使用：pnpm dev / pnpm new-post xxx / pnpm build ...

$shimDir = 'D:\DSH\Workspaces\WebsiteDesign\_tools'
$bundledNode = 'D:\DSH\Data\dsh-runtimes\dsh-primary-runtime\dependencies\node\bin'

# 优先用系统装的 Node；没有就用 DSH 自带的
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
	if (Test-Path (Join-Path $bundledNode 'node.exe')) {
		$env:PATH = "$bundledNode;$env:PATH"
	} else {
		Write-Host '✗ 找不到 Node.js：既没有系统安装，也找不到 DSH 自带的。' -ForegroundColor Red
		return
	}
}

# pnpm 用 _tools 里的包装脚本
if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
	$env:PATH = "$shimDir;$env:PATH"
}

# 这份副本的依赖是 hoisted 布局，保持一致
$env:npm_config_node_linker = 'hoisted'

# Git（桌面便携版 MinGit）
$minGit = 'C:\Users\Brony\Desktop\工具箱\MinGit\cmd'
if ((Test-Path (Join-Path $minGit 'git.exe')) -and ($env:PATH -notlike "*$minGit*")) {
	$env:PATH = "$minGit;$env:PATH"
}

Write-Host '环境已激活（本终端有效）' -ForegroundColor Green
Write-Host ("  node {0}    pnpm {1}" -f (node -v), (pnpm -v))
$gitVersion = try { (git --version) } catch { '未安装' }
Write-Host ("  {0}" -f $gitVersion)
Write-Host ("  目录 {0}" -f $PWD)
Write-Host '现在可以直接用：pnpm dev / pnpm build / git status' -ForegroundColor DarkGray
