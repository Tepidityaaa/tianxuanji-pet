<#
  天选姬桌宠 —— 一键安装
  把本脚本放在解压后的文件夹里，右键 → 使用 PowerShell 运行。

  参数：
    -Dest <路径>   安装到指定目录，默认 %LOCALAPPDATA%\TianxuanjiPet
    -AutoStart     同时设置开机自启
    -NoLaunch      装完不立即启动
    -NoShortcut    不创建桌面快捷方式

  卸载：先退出桌宠，删除安装目录与桌面快捷方式即可；若设过自启，同时删掉
  注册表 HKCU\Software\Microsoft\Windows\CurrentVersion\Run 下的 TianxuanjiPet。
#>
param(
    [string]$Dest,
    [switch]$AutoStart,
    [switch]$NoLaunch,
    [switch]$NoShortcut
)

$ErrorActionPreference = 'Stop'

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$srcExe = Join-Path $here 'clack-clack.exe'
$srcDll = Join-Path $here 'WebView2Loader.dll'
$srcIco = Join-Path $here 'tianxuanji.ico'

if (-not (Test-Path -LiteralPath $srcExe)) {
    Write-Host '没找到 clack-clack.exe —— 请先完整解压，再把脚本放到解压后的文件夹里运行。' -ForegroundColor Red
    Read-Host '按回车退出'
    exit 1
}
if (-not (Test-Path -LiteralPath $srcDll)) {
    Write-Host '没找到 WebView2Loader.dll —— 压缩包不完整，请重新下载。' -ForegroundColor Red
    Read-Host '按回车退出'
    exit 1
}

if ([string]::IsNullOrWhiteSpace($Dest)) {
    $Dest = Join-Path $env:LOCALAPPDATA 'TianxuanjiPet'
}
$Dest = [System.IO.Path]::GetFullPath($Dest)

# 已经在运行就先停掉，避免覆盖 exe 失败
$running = Get-Process -Name 'clack-clack' -ErrorAction SilentlyContinue
if ($running) {
    Write-Host '检测到桌宠正在运行，先关闭再更新…'
    $running | Stop-Process -Force
    Start-Sleep -Milliseconds 800
}

New-Item -ItemType Directory -Force -Path $Dest | Out-Null
foreach ($f in @($srcExe, $srcDll, $srcIco)) {
    if (Test-Path -LiteralPath $f) { Copy-Item -LiteralPath $f -Destination $Dest -Force }
}
foreach ($extra in @('使用说明.md', '创建桌面快捷方式.ps1')) {
    $p = Join-Path $here $extra
    if (Test-Path -LiteralPath $p) { Copy-Item -LiteralPath $p -Destination $Dest -Force }
}

$exe = Join-Path $Dest 'clack-clack.exe'
$ico = Join-Path $Dest 'tianxuanji.ico'

# 桌面快捷方式
$lnkPath = Join-Path ([Environment]::GetFolderPath('Desktop')) '天选姬桌宠.lnk'
if ($NoShortcut) {
    $lnkPath = '(已跳过：-NoShortcut)'
} else {
    $sh = New-Object -ComObject WScript.Shell
    $lnk = $sh.CreateShortcut($lnkPath)
    $lnk.TargetPath = $exe
    $lnk.WorkingDirectory = $Dest
    if (Test-Path -LiteralPath $ico) { $lnk.IconLocation = "$ico,0" } else { $lnk.IconLocation = "$exe,0" }
    $lnk.Description = '天选姬桌宠'
    $lnk.Save()
}

# 开机自启
$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
if ($AutoStart) {
    New-Item -Path $runKey -Force | Out-Null
    Set-ItemProperty -Path $runKey -Name 'TianxuanjiPet' -Value ('"' + $exe + '"')
    Write-Host '已设置开机自启。'
}

Write-Host ''
Write-Host '安装完成：' -ForegroundColor Green
Write-Host "  INSTALL_PATH = $Dest"
Write-Host "  SHORTCUT     = $lnkPath"
Write-Host "  EXE          = $exe"
Write-Host ''
Write-Host '首次运行若弹出“已保护你的电脑”，点「更多信息」→「仍要运行」。'
Write-Host '若窗口空白或一闪就退，请安装 Microsoft Edge WebView2 Runtime（Evergreen）后重试。'

if (-not $NoLaunch) {
    Start-Process -FilePath $exe -WorkingDirectory $Dest
    Write-Host '已启动桌宠。'
}
