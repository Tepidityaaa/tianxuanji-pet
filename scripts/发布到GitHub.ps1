# 发布到 GitHub
# 用法：
#   $env:GITHUB_TOKEN = "ghp_xxx"      # 需要有 repo 权限的 token
#   .\发布到GitHub.ps1 -RepoName tx-pet -Private:$false
#
# 说明：
#   - 优先走 git push（https://github.com/<user>/<repo>.git）
#   - 若 git 通道不可用，会提示改用网页上传或开启代理后重试
param(
    [string]$RepoName = "tx-pet",
    [string]$UserName = "",
    [switch]$Private
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $root

$token = $env:GITHUB_TOKEN
if (-not $token) { throw "请先设置环境变量 GITHUB_TOKEN（需 repo 权限）" }

function Test-GitHub {
    try {
        $null = Invoke-WebRequest -Uri "https://api.github.com/zen" -TimeoutSec 10 -UseBasicParsing
        return $true
    } catch { return $false }
}

if (Test-GitHub) {
    try {
        $headers = @{ Authorization = "token $token"; "User-Agent" = "tx-pet"; Accept = "application/vnd.github+json" }
        if (-not $UserName) {
            $me = Invoke-RestMethod -Uri "https://api.github.com/user" -Headers $headers -TimeoutSec 20
            $UserName = $me.login
        }
        Write-Host "GitHub 用户：$UserName"
        $body = @{ name = $RepoName; private = [bool]$Private; description = "天选姬主题桌宠，基于 Chingyim/Clack-Clack 0.2.37 改造" } | ConvertTo-Json
        try {
            $repo = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body -ContentType "application/json" -TimeoutSec 30
            Write-Host "已创建仓库：$($repo.html_url)"
        } catch {
            Write-Host "创建仓库失败（可能已存在或网络受限）：$($_.Exception.Message)"
        }
        $url = "https://$UserName@github.com/$UserName/$RepoName.git"
        git remote remove origin 2>$null
        git remote add origin $url
        git push -u origin main
        Write-Host "推送完成：https://github.com/$UserName/$RepoName"
    } catch {
        Write-Warning "API 阶段失败：$($_.Exception.Message)"
        Write-Warning "请开启代理后重试，或先在网页新建仓库，再执行：git remote add origin <你的仓库地址>; git push -u origin main"
    }
} else {
    Write-Warning "当前网络访问不了 api.github.com。请开启代理后重试，或手动上传："
    Write-Warning "  1) 浏览器打开 https://github.com/new 新建仓库"
    Write-Warning "  2) 执行：git remote add origin <仓库地址>; git push -u origin main"
}
