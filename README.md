# Minecraft Music Extractor (PowerShell)

一个用于提取 **Minecraft 背景音乐 (BGM)** 和 **唱片音乐** 的 PowerShell 脚本。  
适用于**Minecraft Java Edition**。  
支持从本地 `.minecraft/assets/` 目录复制文件，若缺失则自动从 Mojang 官方资源服务器下载。  
可选择平铺输出或保留目录结构。

---

## ✨ 功能特性

- 提取 **BGM** (`minecraft/sounds/music/*`)
- 提取 **唱片音乐** (`minecraft/sounds/records/*`)
- 默认 **平铺模式**：所有文件直接放在 `assets/bgm/` 下
- 可选 **保留目录结构**：使用 `-KeepStructure` 参数保留 `game/`、`menu/`、`records/` 等子目录
- 自动补全 `.ogg` 扩展名
- 本地缺失时自动从 Mojang 资源服务器下载

---

## 📂 使用方法

1. 将脚本保存为：

   ```
   .minecraft/assets/extract_music.ps1
   ```

2. 打开 PowerShell，进入 `.minecraft/assets/` 目录。

3. 运行脚本（以1.20.1版本为例）：

   - **平铺模式（默认）**  
     ```powershell
     .\extract_music.ps1 -IndexFileName "1.20.1.json"
     ```

   - **保留目录结构**  
     ```powershell
     .\extract_music.ps1 -IndexFileName "1.20.1.json" -KeepStructure
     ```

4. 输出目录为：

   ```
   .minecraft/assets/bgm/
   ```

---

## 📌 注意事项

- 脚本仅复制或下载资源文件，不包含任何 Minecraft 原始资源。  
- 如果某些音乐文件未曾在游戏中播放过，可能需要联网下载。  
- Mojang 官方资源服务器地址：  
  ```
  https://resources.download.minecraft.net/<前两位哈希>/<完整哈希>
  ```

---

## ⚖️ 版权声明
- 本脚本仅为学习与个人备份用途编写。  
- 本工具需配合**正版Minecraft**使用，禁止用于盗版或商业用途。
- **Minecraft 及其所有资源版权归 Mojang Studios / Microsoft 所有。**  
- 本仓库不包含任何受版权保护的音乐文件，仅提供提取与下载工具。  
- 请勿将提取的音乐文件用于商业用途或未经授权的传播。  

---

## 🛠️ 环境要求

- Windows 系统  
- PowerShell 5.1 或更高版本  
- Minecraft 客户端（用于提供 `.minecraft/assets/` 目录）

---

## 📜 示例输出

平铺模式下，输出目录结构示例：

```
bgm/
  calm1.ogg
  calm2.ogg
  menu1.ogg
  cat.ogg
  11.ogg
  ...
```

保留目录结构模式下：

```
bgm/
  game/
    calm1.ogg
    calm2.ogg
  menu/
    menu1.ogg
  records/
    cat.ogg
    11.ogg
```