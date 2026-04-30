#!/bin/bash

# Democratic Navigation - Publisher Script
# 民主导航 - 发布脚本

set -e

echo "🗺️  准备发布 Democratic Navigation..."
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

# 创建提交
echo ""
echo "💾 创建提交..."
git commit -m "Initial commit: Democratic Navigation

🗺️ 民主导航 - 社区策展的知识门户

Features:
- 多语言支持（中/英/波斯/阿拉伯/俄语/土耳其语）
- 500+ 精选资源
- 智能搜索功能
- 抗审查部署
- 社区驱动

Categories:
- 独立媒体
- 知识与工具  
- 翻墙工具
- 人权组织
- 安全通讯

© 2026 Democratic Navigation Community
Supported by Weini Securenet LLC"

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
echo "   - 点击 Save"
echo ""
echo "4️⃣  配置自定义域名（可选）："
echo "   - 在 Pages 设置中添加 democratic-navigation.com"
echo "   - 配置 DNS CNAME 记录"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📚 预期效果:"
echo "   - 自动部署到 GitHub Pages"
echo "   - 多语言知识门户"
echo "   - 社区可编辑资源库"
echo "   - 抗审查镜像网络"
echo ""
echo "🌐 For a Freer Internet!"
echo ""
