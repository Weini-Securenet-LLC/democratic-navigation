<div align="center">

# 🗺️ Democratic Navigation | 民主导航

**Indestructible Offline Human Rights Archive**

*基于 Project Nomad 架构，构建坚不可摧的离线人权资料库*

[![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC%20BY--SA%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-sa/4.0/)
[![Powered by Project Nomad](https://img.shields.io/badge/Powered%20by-Project%20Nomad-blue)](https://github.com/Weini-Securenet-LLC)
[![IPFS Ready](https://img.shields.io/badge/IPFS-Ready-orange)](https://ipfs.io/)
[![Offline First](https://img.shields.io/badge/Offline-First-green)]()

[English](#english) | [中文](#中文) | [فارسی](#فارسی) | [العربية](#العربية)

</div>

---

## 🎯 项目愿景

**当互联网被切断，当网站被封锁，知识依然可以传播**

民主导航是一个基于 **Project Nomad** 架构的去中心化人权资料库，旨在：

- 📚 **离线优先**: 完全可离线使用，无需互联网
- 🛡️ **抗审查**: 多渠道分发，无法完全封锁
- 💾 **可携带**: USB、存储卡、硬盘皆可承载
- 🌐 **去中心化**: IPFS、BitTorrent、邮件、实体传播
- 🔓 **永久可用**: 即使原站被关闭，内容永存
- 🤝 **社区驱动**: 任何人都可以复制、分发、更新

### 为什么需要离线资料库？

在全球网络审查加剧的今天：
- 🚨 互联网随时可能被切断（如2019年伊朗、2021年缅甸）
- 🔒 关键网站被系统性封锁
- 📡 VPN和代理服务不稳定
- 💡 **离线备份是最后的防线**

---

## 🏗️ Project Nomad 架构

### 核心理念

**Nomad Archive（游牧档案）** 是一种弹性信息存储和传播架构：

```
┌─────────────────────────────────────────┐
│         Project Nomad 架构               │
├─────────────────────────────────────────┤
│                                          │
│  ┌──────────┐    ┌──────────┐          │
│  │ 静态网站  │───▶│ 离线包   │          │
│  │ (Hugo)   │    │ (ZIP)    │          │
│  └──────────┘    └──────────┘          │
│       │               │                 │
│       ▼               ▼                 │
│  ┌──────────┐    ┌──────────┐          │
│  │   IPFS   │    │ 种子文件  │          │
│  │  分发    │    │(Torrent) │          │
│  └──────────┘    └──────────┘          │
│       │               │                 │
│       ▼               ▼                 │
│  ┌──────────────────────────┐          │
│  │   去中心化传播网络         │          │
│  │ (P2P + Physical Media)   │          │
│  └──────────────────────────┘          │
│                                          │
└─────────────────────────────────────────┘
```

### 三层防护

1. **在线层**: GitHub Pages、Netlify等托管
2. **分布层**: IPFS、BitTorrent P2P网络
3. **物理层**: USB、SD卡、硬盘、打印

---

## ✨ 核心特性

### 📦 离线完整包

- **单文件HTML**: 所有资源打包在一个HTML文件中
- **静态网站包**: 完整的网站ZIP，解压即用
- **便携应用**: 独立的桌面应用（Electron/Tauri）
- **移动应用**: Android APK，无需Google Play

### 🌐 多渠道分发

#### 在线渠道
- 🌍 **官方网站**: democratic-navigation.com
- 🐙 **GitHub Pages**: weini-securenet-llc.github.io/democratic-navigation
- 🚀 **Netlify/Vercel**: 自动镜像部署
- 🔗 **IPFS网关**: ipfs.io、cloudflare-ipfs.com

#### P2P渠道
- 📡 **IPFS**: 去中心化内容寻址
- 🌱 **BitTorrent**: 种子文件分享
- 💬 **Telegram**: 文件频道分发
- 📧 **邮件**: 压缩包邮件传播

#### 物理渠道
- 💾 **USB驱动器**: U盘拷贝传播
- 💿 **光盘**: CD/DVD刻录
- 📄 **打印版**: 关键文档打印
- 🗂️ **SD卡**: 微型存储卡隐藏携带

### 📚 内容分类

#### 核心资料

1. **人权文献**
   - 《世界人权宣言》
   - 国际人权公约
   - 区域人权文件
   - 人权案例库

2. **独立媒体**
   - 国际广播电台
   - 独立新闻网站
   - 公民记者平台
   - 真相存档

3. **翻墙工具**
   - VPN/代理工具介绍
   - 配置教程
   - 离线安装包
   - 使用指南

4. **安全指南**
   - 数字安全手册
   - 加密通讯教程
   - 匿名上网指南
   - 隐私保护技巧

5. **历史档案**
   - 重大事件记录
   - 被删除的内容
   - 审查证据
   - 见证者记录

#### 区域特供

- 🇨🇳 **中国**: 六四、白纸运动、维权案例
- 🇮🇷 **伊朗**: 女性权利、示威记录
- 🇷🇺 **俄罗斯**: 独立媒体、反战声音
- 🇲🇲 **缅甸**: 军政府暴行记录
- 🌍 **全球**: 普遍人权资料

---

## 🚀 快速开始

### 方式1: 在线访问

**主站**: https://democratic-navigation.com

**镜像**:
- GitHub: https://weini-securenet-llc.github.io/democratic-navigation/
- Netlify: https://democratic-navigation.netlify.app/
- IPFS: `ipfs://QmXxxxxxxxxxxxxxx` (自动更新)

### 方式2: 下载离线包

#### 完整静态网站包 (推荐)
```bash
# 下载最新版本
wget https://github.com/Weini-Securenet-LLC/democratic-navigation/releases/latest/download/democratic-navigation-full.zip

# 解压
unzip democratic-navigation-full.zip

# 打开 index.html 即可使用
```

#### 单文件版本
```bash
# 下载单文件HTML（所有资源内嵌）
wget https://github.com/Weini-Securenet-LLC/democratic-navigation/releases/latest/download/democratic-navigation.html

# 用浏览器打开即可
```

#### 便携应用
```bash
# Windows
democratic-navigation-windows.exe

# macOS
democratic-navigation-macos.dmg

# Linux
democratic-navigation-linux.AppImage
```

### 方式3: IPFS 访问

```bash
# 使用 IPFS 命令行
ipfs get QmXxxxxxxxxxxxxxx

# 或访问 IPFS 网关
https://ipfs.io/ipfs/QmXxxxxxxxxxxxxxx
https://cloudflare-ipfs.com/ipfs/QmXxxxxxxxxxxxxxx
```

### 方式4: 种子下载

```bash
# 使用 BitTorrent 客户端
# 下载种子文件
wget https://github.com/Weini-Securenet-LLC/democratic-navigation/releases/latest/download/democratic-navigation.torrent

# 用 qBittorrent、Transmission 等打开种子
```

---

## 💾 分发与传播

### 作为个人

#### 在线分享
- 📤 上传到个人网盘（Google Drive、Dropbox）
- 📧 通过加密邮件发送给需要的人
- 💬 在安全的群组中分享链接
- 🔗 在社交媒体适度宣传

#### 物理传播
- 💾 拷贝到U盘送给朋友
- 💿 刻录光盘作为备份
- 📱 通过蓝牙/AirDrop传输
- 🗂️ 存储在SD卡中

### 作为组织

#### 大规模部署
```bash
# 克隆仓库
git clone https://github.com/Weini-Securenet-LLC/democratic-navigation.git

# 构建本地版本
cd democratic-navigation
hugo --minify

# 部署到内网服务器
cp -r public/* /var/www/democratic-navigation/

# 生成种子文件
transmission-create -o democratic-navigation.torrent public/

# 钉住到 IPFS
ipfs add -r public/
```

#### 制作实体副本
```bash
# 生成打印版PDF
./scripts/generate-print-version.sh

# 批量制作U盘
./scripts/batch-create-usb.sh /dev/sdb

# 刻录光盘
./scripts/burn-to-disc.sh democratic-navigation.iso
```

---

## 🔧 本地部署

### 构建静态网站

```bash
# 克隆仓库
git clone https://github.com/Weini-Securenet-LLC/democratic-navigation.git
cd democratic-navigation

# 安装 Hugo
# macOS
brew install hugo

# Linux
sudo apt install hugo

# 构建
hugo --minify

# 本地预览
hugo server
```

### 生成离线包

```bash
# 生成完整离线包
npm run build:offline

# 生成单文件版本
npm run build:single-file

# 生成便携应用
npm run build:portable
```

### Docker 部署

```bash
# 运行容器
docker-compose up -d

# 访问 http://localhost:8080
```

---

## 🛡️ 安全使用指南

### 下载和验证

```bash
# 下载文件
wget https://github.com/Weini-Securenet-LLC/democratic-navigation/releases/latest/download/democratic-navigation.zip

# 下载签名
wget https://github.com/Weini-Securenet-LLC/democratic-navigation/releases/latest/download/democratic-navigation.zip.sig

# 验证签名（推荐）
gpg --verify democratic-navigation.zip.sig democratic-navigation.zip
```

### 使用建议

- ✅ **保存多份备份**: 不同设备、不同位置
- ✅ **定期更新**: 每月下载最新版本
- ✅ **验证完整性**: 检查文件哈希值
- ⚠️ **注意安全**: 在安全环境下访问敏感内容
- ⚠️ **保护他人**: 传播时注意对方安全

### 在审查环境中使用

- 🔐 使用 VPN/Tor 下载
- 💾 保存到加密存储
- 🚫 避免在公共网络传输
- 🤐 谨慎选择分享对象

---

## 🤝 如何贡献

### 内容贡献

1. **添加资源**: 提交人权文献、媒体链接
2. **更新信息**: 报告失效链接、更新状态
3. **翻译**: 翻译成更多语言
4. **区域内容**: 贡献本地人权资料

### 技术贡献

1. **改进架构**: 优化离线性能
2. **扩展分发**: 增加新的传播渠道
3. **移植平台**: 开发新平台版本
4. **安全加固**: 增强隐私保护

### 传播贡献

1. **托管镜像**: 提供额外的访问点
2. **做种分享**: 保持种子活跃
3. **物理分发**: 制作和分发实体副本
4. **教育推广**: 教人如何使用

详见: [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 📊 项目统计

- 📚 **人权文献**: 1000+ 文档
- 🌐 **媒体链接**: 500+ 来源
- 🌍 **支持语言**: 10+ 语言
- 💾 **离线包大小**: ~50MB
- 📡 **IPFS节点**: 分布式存储
- 🌱 **种子做种**: 全球P2P

---

## 🏛️ Project Nomad 生态

民主导航是 **Weini Securenet** 的 **Project Nomad** 计划的第一个实现：

### Project Nomad 系列

1. **Democratic Navigation** ✅ (本项目)
   - 人权资料离线存档

2. **Historical Archive** 🚧
   - 历史事件完整记录

3. **Censored Content Backup** 🚧
   - 被删除内容备份

4. **Digital Library** 📝
   - 禁书和学术资料

### 架构组件

- 📦 **Nomad Core**: 离线打包引擎
- 🌐 **Nomad Sync**: P2P同步协议
- 💾 **Nomad Store**: 分布式存储
- 🔐 **Nomad Vault**: 加密存档

---

## 📞 联系我们

- 💬 **Telegram**: [@democratic_nav](https://t.me/democratic_nav)
- 🐙 **GitHub**: [Issues](https://github.com/Weini-Securenet-LLC/democratic-navigation/issues)
- 📧 **Email**: weinidaohang@proton.me
- 🌐 **Website**: [weinidaohang.com](https://weinidaohang.com/)

---

## ⚖️ 许可证

内容采用 **CC BY-SA 4.0** 许可证
代码采用 **MIT** 许可证

- ✅ 自由分享、修改、传播
- ✅ 商业使用
- ⚠️ 署名要求
- ⚠️ 相同方式共享

---

## 🙏 致谢

感谢所有为信息自由和人权而战的人们：

- 🌟 所有贡献者和镜像提供者
- 📰 冒险报道真相的记者
- 🛡️ 人权捍卫者和活动家
- 💻 IPFS、BitTorrent 开源社区
- 🌐 Weini Securenet LLC

**特别致敬**: 所有在极权下传播真相的勇士

---

<div align="center">

### 🗺️ Knowledge Cannot Be Destroyed

*知识无法被摧毁，真相终将传播*

**即使互联网被切断，民主导航依然在传播**

**© 2026 Democratic Navigation Community**  
Powered by [Project Nomad](https://weinidaohang.com/) | [Weini Securenet LLC](https://github.com/Weini-Securenet-LLC)

</div>
