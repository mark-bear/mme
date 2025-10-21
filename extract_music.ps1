# 提取 Minecraft 音乐（BGM + 唱片）
# 默认平铺到 bgm/ 下，加上 -KeepStructure 参数则保留目录结构
# 如果本地 objects 缺失文件，则自动从 Mojang 资源服务器下载

param(
    [string]$IndexFileName,
    [switch]$KeepStructure
)

$ErrorActionPreference = "Stop"

# 路径设定
$AssetsRoot = $PSScriptRoot
$IndexPath  = Join-Path $AssetsRoot ("indexes/" + $IndexFileName)
$ObjectsDir = Join-Path $AssetsRoot "objects"
$OutDir     = Join-Path $AssetsRoot "bgm"

if (-not (Test-Path $OutDir)) {
    New-Item -ItemType Directory -Path $OutDir | Out-Null
}

# 读取 JSON
if (-not (Test-Path $IndexPath)) {
    throw "未找到索引文件: $IndexPath"
}
$indexJson = Get-Content -Path $IndexPath -Raw | ConvertFrom-Json
$entries   = $indexJson.objects.PSObject.Properties

# 匹配音乐资源（BGM + 唱片）
$musicEntries = $entries | Where-Object {
    $_.Name -like "minecraft/sounds/music/*" -or
    $_.Name -like "minecraft/sounds/records/*"
}

if (-not $musicEntries -or $musicEntries.Count -eq 0) {
    Write-Warning "未找到任何音乐资源，请确认索引文件版本。"
}

$copied = 0; $downloaded = 0; $failed = 0

foreach ($entry in $musicEntries) {
    $virtualPath = $entry.Name
    $info        = $entry.Value
    $hash        = $info.hash

    if (-not $hash -or $hash.Length -lt 3) { continue }

    $subdir = $hash.Substring(0, 2)
    $src    = Join-Path $ObjectsDir (Join-Path $subdir $hash)

    # 输出文件路径
    if ($KeepStructure) {
        # 去掉前缀 "minecraft/sounds/"
        $relativePath = $virtualPath -replace "^minecraft/sounds/", ""
        if ($relativePath -notmatch "\.ogg$") {
            $relativePath = "$relativePath.ogg"
        }
        $dest = Join-Path $OutDir $relativePath
        $destDir = Split-Path $dest -Parent
        if (-not (Test-Path $destDir)) {
            New-Item -ItemType Directory -Path $destDir -Force | Out-Null
        }
    } else {
        # 平铺模式：只取文件名
        $fileName = Split-Path $virtualPath -Leaf
        if ($fileName -notmatch "\.ogg$") {
            $fileName = "$fileName.ogg"
        }
        $dest = Join-Path $OutDir $fileName
    }

    try {
        if (Test-Path $src) {
            Copy-Item -LiteralPath $src -Destination $dest -Force
            Write-Host "已复制: $virtualPath -> $dest"
            $copied++
        } else {
            $url = "https://resources.download.minecraft.net/$subdir/$hash"
            Write-Host "本地缺失，尝试下载: $url"
            Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
            Write-Host "已下载: $virtualPath -> $dest"
            $downloaded++
        }
    } catch {
        Write-Warning "处理失败: $virtualPath -> $dest。错误: $($_.Exception.Message)"
        $failed++
    }
}

Write-Host "`n完成。"
Write-Host "  已复制：$copied"
Write-Host "  已下载：$downloaded"
Write-Host "  失败：  $failed"
Write-Host "输出目录：$OutDir"
