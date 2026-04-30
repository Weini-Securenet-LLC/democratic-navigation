# Project Nomad 架构文档

## 概述

**Project Nomad** 是一个弹性的、去中心化的信息存储和传播架构，旨在确保关键信息即使在极端审查环境下也能持续传播。

## 设计原则

### 1. 离线优先 (Offline First)

所有内容必须能够完全离线使用：
- 静态HTML/CSS/JS，无外部依赖
- 内嵌所有资源（图片、字体、样式）
- 本地搜索功能（无需服务器）
- 完整的导航和索引

### 2. 多渠道分发 (Multi-Channel Distribution)

通过多种渠道确保可达性：
- **中心化托管**: GitHub Pages, Netlify, Vercel
- **去中心化网络**: IPFS, BitTorrent
- **社交平台**: Telegram, 邮件列表
- **物理媒介**: USB, SD卡, 光盘, 打印

### 3. 抗审查 (Censorship Resistant)

设计上抵抗各种审查手段：
- 无单点故障
- 多域名镜像
- P2P自动发现
- 离线可用性

### 4. 易于复制 (Easy Replication)

任何人都能轻松创建副本：
- 单命令克隆
- 一键打包
- 自动化构建
- 标准化格式

## 技术架构

### 架构层次

```
┌─────────────────────────────────────────────────────┐
│                   用户层                             │
│  ┌──────┐  ┌──────┐  ┌──────┐  ┌──────┐           │
│  │浏览器│  │桌面应用│ │移动应用│  │打印版│           │
│  └──────┘  └──────┘  └──────┘  └──────┘           │
└────────┬────────────────┬───────────┬──────────────┘
         │                │           │
┌────────▼────────────────▼───────────▼──────────────┐
│                   内容层                             │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐         │
│  │ 静态网站  │  │ 离线包   │  │ 便携应用  │         │
│  │  (Hugo)  │  │  (ZIP)   │  │(Electron)│         │
│  └──────────┘  └──────────┘  └──────────┘         │
└────────┬────────────────┬───────────┬──────────────┘
         │                │           │
┌────────▼────────────────▼───────────▼──────────────┐
│                   分发层                             │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐         │
│  │  GitHub  │  │   IPFS   │  │ 种子文件  │         │
│  │  Pages   │  │  网络    │  │(Torrent) │         │
│  └──────────┘  └──────────┘  └──────────┘         │
│                                                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐         │
│  │ Netlify  │  │ Telegram │  │  邮件    │         │
│  │  Mirror  │  │  频道    │  │  列表    │         │
│  └──────────┘  └──────────┘  └──────────┘         │
└────────┬────────────────┬───────────┬──────────────┘
         │                │           │
┌────────▼────────────────▼───────────▼──────────────┐
│                   存储层                             │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐         │
│  │   Git    │  │   IPFS   │  │ 物理存储  │         │
│  │ 仓库     │  │  节点    │  │  媒介    │         │
│  └──────────┘  └──────────┘  └──────────┘         │
└─────────────────────────────────────────────────────┘
```

### 内容格式

#### 1. 静态网站 (Hugo)

使用 Hugo 生成静态网站：

```yaml
# config.toml
baseURL = "https://democratic-navigation.com"
title = "Democratic Navigation"

[params]
  offline = true  # 启用离线模式
  embedResources = true  # 内嵌所有资源
  generateIndex = true  # 生成离线索引
  enableSearch = true  # 启用本地搜索
```

#### 2. 离线包格式

```
democratic-navigation-offline.zip
├── index.html              # 主页
├── assets/
│   ├── css/
│   │   └── main.min.css   # 内嵌样式
│   ├── js/
│   │   ├── search.min.js  # 本地搜索
│   │   └── app.min.js     # 应用逻辑
│   └── data/
│       └── index.json     # 搜索索引
├── content/
│   ├── articles/          # 文章
│   ├── resources/         # 资源
│   └── guides/            # 指南
├── offline.manifest       # 离线清单
└── README.txt             # 使用说明
```

#### 3. 单文件版本

所有内容打包到单个 HTML 文件：

```html
<!DOCTYPE html>
<html>
<head>
    <style>
        /* 内嵌所有CSS */
    </style>
</head>
<body>
    <!-- 内容 -->
    <script>
        // 内嵌所有JavaScript
        // Base64编码的资源
    </script>
</body>
</html>
```

### 分发机制

#### 1. IPFS 分发

```bash
# 添加到 IPFS
ipfs add -r public/

# 获取 CID
# QmXxxxxxxxxxxxxxx

# 钉住到公共网关
ipfs pin add QmXxxxxxxxxxxxxxx

# 发布到 IPNS
ipfs name publish QmXxxxxxxxxxxxxxx
```

#### 2. BitTorrent 分发

```bash
# 创建种子
transmission-create \
  -o democratic-navigation.torrent \
  -t http://tracker1.example.com:6969/announce \
  -t http://tracker2.example.com:6969/announce \
  -c "Democratic Navigation - Offline Archive" \
  public/

# 开始做种
transmission-remote -a democratic-navigation.torrent
```

#### 3. GitHub Releases

每次更新自动生成 Release：

```yaml
# .github/workflows/release.yml
on:
  push:
    tags:
      - 'v*'

jobs:
  release:
    - name: Build offline package
      run: npm run build:offline
    
    - name: Create Release
      uses: softprops/action-gh-release@v1
      with:
        files: |
          democratic-navigation-full.zip
          democratic-navigation.html
          democratic-navigation.torrent
```

### 同步机制

#### 版本控制

```json
{
  "version": "2.1.0",
  "build": "2026-04-30",
  "contentHash": "sha256:abcd1234...",
  "ipfsCID": "QmXxxxxxxxxxxxxx",
  "torrentHash": "1234567890abcdef",
  "mirrors": [
    "https://democratic-navigation.com",
    "https://weini-securenet-llc.github.io/democratic-navigation",
    "https://democratic-navigation.netlify.app"
  ]
}
```

#### 更新检测

```javascript
// 离线包内置更新检测
async function checkForUpdates() {
  const currentVersion = "2.0.0";
  
  // 尝试多个源
  const sources = [
    "https://democratic-navigation.com/version.json",
    "https://api.github.com/repos/Weini-Securenet-LLC/democratic-navigation/releases/latest",
    "ipfs://QmXxxxxxxxxxxxxx/version.json"
  ];
  
  for (const source of sources) {
    try {
      const response = await fetch(source);
      const data = await response.json();
      if (data.version > currentVersion) {
        return {
          hasUpdate: true,
          version: data.version,
          downloadUrl: data.downloadUrl
        };
      }
    } catch (e) {
      // 尝试下一个源
      continue;
    }
  }
  
  return { hasUpdate: false };
}
```

## 实施指南

### 构建流程

```bash
# 1. 克隆仓库
git clone https://github.com/Weini-Securenet-LLC/democratic-navigation.git
cd democratic-navigation

# 2. 安装依赖
npm install

# 3. 构建所有格式
npm run build:all

# 这将生成:
# - public/ (静态网站)
# - dist/democratic-navigation-full.zip (完整离线包)
# - dist/democratic-navigation.html (单文件版本)
# - dist/democratic-navigation-win.exe (Windows便携版)
# - dist/democratic-navigation-mac.dmg (macOS应用)
# - dist/democratic-navigation-linux.AppImage (Linux应用)

# 4. 上传到 IPFS
ipfs add -r public/ > ipfs.txt

# 5. 创建种子
npm run create:torrent

# 6. 发布 Release
gh release create v2.1.0 dist/*
```

### 镜像部署

```bash
# 部署到自己的服务器
rsync -avz public/ user@server:/var/www/democratic-navigation/

# 或使用 Docker
docker run -d -p 80:80 -v $(pwd)/public:/usr/share/nginx/html nginx
```

### 物理分发

```bash
# 批量制作 USB
for device in /dev/sd{b..z}; do
  if [ -b "$device" ]; then
    sudo mkfs.ext4 -L "DemocraticNav" "$device"1
    sudo mount "$device"1 /mnt/usb
    sudo cp -r public/* /mnt/usb/
    sudo umount /mnt/usb
  fi
done
```

## 安全考虑

### 内容完整性

```bash
# 生成校验和
sha256sum democratic-navigation-full.zip > SHA256SUMS

# 签名
gpg --detach-sign --armor SHA256SUMS
```

### 用户验证

```bash
# 下载文件
wget https://github.com/.../democratic-navigation-full.zip
wget https://github.com/.../SHA256SUMS
wget https://github.com/.../SHA256SUMS.asc

# 验证签名
gpg --verify SHA256SUMS.asc SHA256SUMS

# 检查校验和
sha256sum -c SHA256SUMS
```

## 未来扩展

### 计划功能

1. **自动更新**: P2P 自动同步更新
2. **版本差异**: 仅下载变更内容
3. **加密存档**: 敏感内容加密保护
4. **多格式导出**: PDF、EPUB、Markdown
5. **离线编辑**: 本地添加笔记和注释

### 技术演进

- [ ] WebAssembly 优化
- [ ] Service Worker 离线支持
- [ ] IndexedDB 本地存储
- [ ] WebRTC P2P 同步
- [ ] Progressive Web App

---

**© 2026 Project Nomad | Weini Securenet LLC**
