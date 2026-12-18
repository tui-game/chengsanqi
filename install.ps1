# One-line installer for Terminal Chengsanqi (https://github.com/tui-game/chengsanqi)
# Downloads the prebuilt native Windows executable from GitHub Releases (no Python required).
#
# Usage:
#   irm https://raw.githubusercontent.com/tui-game/chengsanqi/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "tui-game/chengsanqi"
$Asset = "csq-windows-x64.zip"
$Version = if ($env:CSQ_VERSION) { $env:CSQ_VERSION } else { "latest" }
$InstallDir = if ($env:CSQ_INSTALL_DIR) { $env:CSQ_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "csq" }

if ($Version -eq "latest") {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

if ($env:CSQ_MIRROR) {
    $Url = "$($env:CSQ_MIRROR.TrimEnd('/'))/$Url"
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("csq_install_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null

try {
    $ZipPath = Join-Path $TmpDir $Asset
    Write-Host "==> 正在下载 $Asset..." -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

    $TargetExe = Join-Path $InstallDir "csq.exe"
    Move-Item -Path (Join-Path $TmpDir "csq.exe") -Destination $TargetExe -Force

    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $PathParts = @()
    if ($UserPath) {
        $PathParts = $UserPath -split ";" | Where-Object { $_ -ne "" }
    }
    if ($PathParts -notcontains $InstallDir) {
        $NewUserPath = ($PathParts + $InstallDir) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $NewUserPath, "User")
    }
    if (($env:Path -split ";") -notcontains $InstallDir) {
        $env:Path = "$InstallDir;$env:Path"
    }

    Write-Host ""
    Write-Host "安装成功: $TargetExe" -ForegroundColor Green
    Write-Host "推荐使用 Windows Terminal 运行：" -ForegroundColor Cyan
    Write-Host "  csq                         # 单机人机成三棋（默认暗黑摸鱼主题）"
    Write-Host "  csq --online --name 你的昵称 # 公网建房约战（获取 6 位房间码）"
    Write-Host "  csq --host   --name 你的昵称 # 开设局域网联机棋室"
    Write-Host "  csq --lan    --name 你的昵称 # 自动发现加入局域网棋室"
} finally {
    Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
