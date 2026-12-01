# 天选姬桌宠 —— 创建桌面快捷方式
# 用法：把本脚本放在解压后的桌宠文件夹里，右键 → 使用 PowerShell 运行。
# 图标取自同目录的 tianxuanji.ico；删掉 ico 会退回程序自带图标。

$ErrorActionPreference = 'Stop'

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$exe = Join-Path $here '天选姬桌宠.exe'
$ico = Join-Path $here 'tianxuanji.ico'

if (-not (Test-Path -LiteralPath $exe)) {
    Write-Host '没找到 天选姬桌宠.exe —— 请把本脚本放到解压后的桌宠文件夹里再运行。' -ForegroundColor Red
    Read-Host '按回车退出'
    exit 1
}

$lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) '天选姬桌宠.lnk'
$sh = New-Object -ComObject WScript.Shell
$s = $sh.CreateShortcut($lnk)
$s.TargetPath = $exe
$s.WorkingDirectory = $here
if (Test-Path -LiteralPath $ico) { $s.IconLocation = "$ico,0" } else { $s.IconLocation = "$exe,0" }
$s.Description = '天选姬桌宠'
$s.Save()

Write-Host "已创建桌面快捷方式：$lnk"
Write-Host '直接双击桌面上的「天选姬桌宠」即可启动。'
Start-Sleep -Seconds 2
