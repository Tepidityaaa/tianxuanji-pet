# 天选姬桌宠 · 推送到 GitHub
# 用法：先在浏览器里建好空仓库（不要初始化 README），再右键用 PowerShell 运行本脚本。
# 仓库地址：https://github.com/Tepidityaaa/tianxuanji-pet

$ErrorActionPreference = "Stop"
$repo = "https://github.com/Tepidityaaa/tianxuanji-pet.git"
$dir  = Split-Path -Parent $MyInvocation.MyCommand.Path

Set-Location $dir

# 允许弹出 Git Credential Manager 登录窗口（首次推送会要求登录 GitHub）
$env:GIT_TERMINAL_PROMPT = "1"
$env:GCM_INTERACTIVE    = "always"

git remote remove origin 2>$null
git remote add origin $repo

Write-Host "正在推送，若弹出「Connect to GitHub」窗口，请点 Sign in with your browser 完成授权……" -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "推送完成：https://github.com/Tepidityaaa/tianxuanji-pet" -ForegroundColor Green
    Write-Host "接下来在仓库页面右侧 Releases → Draft a new release，tag 填 v0.2.37-tx.3，"
    Write-Host "把 release\天选姬桌宠-0.2.37-便携版.zip 拖进去发布即可。"
} else {
    Write-Host "推送失败，把上面的报错发给我。" -ForegroundColor Red
}
