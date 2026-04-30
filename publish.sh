#!/bin/bash

# Democratic Navigation - Publisher Script
# 民主导航 - 发布脚本 (Project Nomad 架构)

set -e

echo "🗺️  准备发布 Democratic Navigation (Project Nomad)..."
echo ""

# 检查是否在正确的目录
if [ ! -f "README.md" ] || [ ! -f "data/resources.yml" ]; then
    echo "❌ 错误: 找不到必要的文件"
    echo "请在 democratic-navigation 目录中运行此脚本"
    exit 1
fi

# 初始化 Git 仓库
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    echo "✅ Git 仓库已初始化"
else
    echo "✅ Git 仓库已存在"
fi

# 添加所有文件
echo ""
echo "📝 添加文件..."
git add .

# 检查是否有更改需要提交
if git diff --staged --quiet; then
    echo "✅ 所有更改已提交"
else
    # 创建提交
    echo ""
    echo "💾 创建提交..."
    git commit -m "Initial Release: Democratic Navigation (Project Nomad)

🗺️ 基于 Project Nomad 架构的坚不可摧离线人权资料库

Core Features:
- 📚 离线优先设计
- 🛡️ 多渠道分发 (IPFS + BitTorrent + Physical)
- 🌐 去中心化传播网络
- 💾 可携带存储（USB/SD/光盘）
- 🔓 永久可用的人权资料

Content:
- 人权文献（世界人权宣言等）
- 独立媒体资源
- 翻墙工具指南
- 安全通讯教程
- 历史档案记录

Distribution:
- Static website (Hugo)
- Offline packages (ZIP)
- Single-file HTML
- IPFS storage
- BitTorrent seeding
- Physical media templates

Architecture:
- Project Nomad 三层防护
- 在线层: GitHub Pages, Netlify
- 分布层: IPFS, BitTorrent
- 物理层: USB, 打印

Documentation:
- 完整的 Project Nomad 架构文档
- 构建和分发脚本
- 安全使用指南
- 多语言支持

Mission:
当互联网被切断，当网站被封锁，知识依然可以传播

© 2026 Democratic Navigation Community
Powered by Project Nomad | Weini Securenet LLC"
fi

# 设置主分支
echo ""
echo "🌿 设置主分支..."
git branch -M main

# 添加远程仓库
REMOTE_URL="git@github.com-weini:Weini-Securenet-LLC/democratic-navigation.git"
if git remote | grep -q "origin"; then
    echo "🔗 更新远程仓库地址..."
    git remote set-url origin "$REMOTE_URL"
else
    echo "🔗 添加远程仓库..."
    git remote add origin "$REMOTE_URL"
fi

echo ""
echo "✅ 准备完成！"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 下一步操作："
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "1️⃣  在 GitHub 创建仓库："
echo "   名称: democratic-navigation"
echo "   组织: Weini-Securenet-LLC"
echo "   描述: 🗺️ Indestructible Offline Human Rights Archive | Powered by Project Nomad"
echo "   可见性: Public"
echo "   不要添加 README、.gitignore 或 LICENSE"
echo ""
echo "   快速创建链接："
echo "   https://github.com/organizations/Weini-Securenet-LLC/repositories/new"
echo ""
echo "2️⃣  创建后，运行以下命令推送："
echo "   git push -u origin main"
echo ""
echo "3️⃣  启用 GitHub Pages:"
echo "   - 进入仓库 Settings → Pages"
echo "   - Source: Deploy from a branch"
echo "   - Branch: gh-pages / (root)"
echo "   - 可选: 配置自定义域名 democratic-navigation.com"
echo ""
echo "4️⃣  配置仓库设置："
echo "   Topics: human-rights, censorship, freedom, offline, ipfs,"
echo "          nomad, archive, decentralized, bittorrent"
echo "   Website: https://weinidaohang.com/"
echo "   Enable: Issues, Discussions, Projects"
echo ""
echo "5️⃣  首次发布："
echo "   - 创建 tag: git tag -a v1.0.0 -m 'First Release'"
echo "   - 推送 tag: git push origin v1.0.0"
echo "   - GitHub Actions 将自动构建离线包和创建 Release"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🎯 项目特点:"
echo "   - 🏗️ Project Nomad 架构"
echo "   - 📦 自动构建离线包"
echo "   - 🌐 IPFS + BitTorrent 分发"
echo "   - 💾 物理媒介支持"
echo "   - 🛡️ 坚不可摧的传播网络"
echo "   - 📚 1000+ 人权资料"
echo "   - 🌍 10+ 语言支持"
echo ""
echo "💡 构建和分发："
echo "   npm run build:offline  # 构建离线包"
echo "   npm run upload:ipfs    # 上传到IPFS"
echo "   npm run create:torrent # 创建种子"
echo ""
echo "🗺️ Knowledge Cannot Be Destroyed!"
echo ""
