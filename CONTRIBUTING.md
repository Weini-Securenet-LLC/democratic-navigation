# 贡献指南 | Contributing Guide

感谢你对**民主导航**项目的关注！我们欢迎所有形式的贡献。

## 📋 目录

- [行为准则](#行为准则)
- [我能贡献什么？](#我能贡献什么)
- [如何添加新资源](#如何添加新资源)
- [翻译指南](#翻译指南)
- [技术贡献](#技术贡献)
- [审核流程](#审核流程)

---

## 🤝 行为准则

本项目遵循 [贡献者公约行为准则](CODE_OF_CONDUCT.md)。参与项目即表示您同意遵守其条款。

核心原则：
- 尊重所有参与者
- 包容不同观点
- 接受建设性批评
- 关注项目目标
- 保护贡献者安全

---

## 💡 我能贡献什么？

### 1. 添加新资源 ⭐ 最常见

推荐有价值的信息源：
- 独立媒体网站
- 人权组织
- 知识库和工具
- 安全通讯应用
- 翻墙工具

### 2. 更新现有内容

- 报告失效链接
- 更新可用性状态
- 改进资源描述
- 添加镜像地址

### 3. 翻译

帮助翻译成更多语言：
- 界面文本
- 资源描述
- 文档

### 4. 技术改进

- 修复Bug
- 优化性能
- 改进用户体验
- 增加新功能

### 5. 传播推广

- 分享给需要的人
- 在社交媒体宣传
- 撰写使用指南
- 制作视频教程

---

## 📝 如何添加新资源

### 方式1: 通过 Issue（推荐给非技术用户）

1. 前往 [Issues](https://github.com/Weini-Securenet-LLC/democratic-navigation/issues)
2. 点击 "New Issue"
3. 选择 "新资源推荐" 模板
4. 填写以下信息：
   - 资源名称
   - 网址
   - 简短描述
   - 分类（媒体/工具/组织等）
   - 语言
   - 可用性状态
5. 提交Issue，等待社区审核

### 方式2: 通过 Pull Request（推荐给开发者）

#### 步骤1: Fork 仓库

点击页面右上角的 "Fork" 按钮

#### 步骤2: 克隆到本地

```bash
git clone https://github.com/你的用户名/democratic-navigation.git
cd democratic-navigation
```

#### 步骤3: 创建新分支

```bash
git checkout -b add-resource-资源名称
```

#### 步骤4: 编辑资源文件

编辑 `data/resources.yml`，添加新资源：

```yaml
- category: 独立媒体
  category_en: Independent Media
  icon: fa-newspaper
  resources:
    - title: 示例媒体
      title_en: Example Media
      url: https://example.com
      description: 这是一个示例媒体的描述
      description_en: This is an example media description
      logo: https://example.com/logo.png
      status: accessible  # 可选: accessible, restricted, blocked
      status_text: 可访问
      status_text_en: Accessible
      languages:
        - zh
        - en
      mirrors:  # 可选：镜像地址
        - https://mirror1.example.com
        - https://mirror2.example.com
      updated: 2026-04-30
```

#### 步骤5: 提交更改

```bash
git add data/resources.yml
git commit -m "Add: 新增资源 - 示例媒体"
```

#### 步骤6: 推送到你的 Fork

```bash
git push origin add-resource-资源名称
```

#### 步骤7: 创建 Pull Request

1. 访问你的 Fork 页面
2. 点击 "Pull Request"
3. 填写PR描述：
   - 添加了什么资源
   - 为什么推荐
   - 可用性验证
4. 提交PR

---

## 🌍 翻译指南

### 支持的语言

- 中文 (简体/繁体) - `zh`
- English - `en`
- فارسی (Persian) - `fa`
- العربية (Arabic) - `ar`
- Русский (Russian) - `ru`
- Türkçe (Turkish) - `tr`

### 翻译流程

1. 选择要翻译的语言
2. 复制 `i18n/zh.yaml` 为 `i18n/[语言代码].yaml`
3. 翻译所有文本条目
4. 测试翻译效果
5. 提交PR

### 翻译注意事项

- 保持语气专业但友好
- 注意术语一致性
- 考虑文化差异
- RTL语言（阿拉伯语、波斯语）注意布局

---

## 💻 技术贡献

### 开发环境设置

```bash
# 安装依赖
npm install

# 或使用 Hugo
hugo server -D

# 运行测试
npm test
```

### 代码规范

- 遵循现有代码风格
- 添加必要的注释
- 编写测试用例
- 更新文档

### 提交信息格式

使用语义化提交信息：

```
<类型>: <简短描述>

<详细描述>（可选）

<相关Issue>（可选）
```

**类型**:
- `Add`: 添加新功能或资源
- `Fix`: 修复Bug
- `Update`: 更新内容
- `Remove`: 删除内容
- `Refactor`: 重构代码
- `Docs`: 文档更新
- `Style`: 样式调整
- `Test`: 测试相关

**示例**:
```
Add: 新增BBC中文资源

- 添加BBC中文官网
- 添加3个镜像地址
- 验证可访问性

Closes #123
```

---

## 🔍 审核流程

### 资源审核标准

所有新资源会经过审核，确保：

1. **可信度**
   - 来源可验证
   - 内容质量高
   - 无虚假信息

2. **安全性**
   - 使用HTTPS
   - 无恶意软件
   - 无钓鱼风险

3. **相关性**
   - 符合项目主题
   - 对目标用户有价值
   - 不重复现有资源

4. **可访问性**
   - 网站可正常访问
   - 提供镜像地址（如适用）
   - 标注访问限制

### 审核时间

- **简单添加**: 1-3天
- **复杂修改**: 3-7天
- **紧急更新**: 24小时内

### PR 合并条件

- ✅ 通过自动化测试
- ✅ 至少1名维护者审核通过
- ✅ 符合内容标准
- ✅ 无冲突

---

## 🚨 报告问题

### 失效链接

使用 Issue 模板 "链接失效报告"：
- 失效的资源名称
- 原始URL
- 替代链接（如有）

### 安全问题

**请勿公开提交安全漏洞！**

发送邮件至: weinidaohang@proton.me
主题: [SECURITY] Democratic Navigation

---

## 🎖️ 贡献者名单

感谢所有贡献者！你的名字将出现在：
- [CONTRIBUTORS.md](CONTRIBUTORS.md)
- 项目README
- 年度报告

---

## 📞 获取帮助

如有任何问题：

- 💬 [GitHub Discussions](https://github.com/Weini-Securenet-LLC/democratic-navigation/discussions)
- 📧 Email: weinidaohang@proton.me
- 💬 Telegram: [@democratic_nav](https://t.me/democratic_nav)

---

## 📄 许可证

贡献到本项目的内容将使用 [CC BY-SA 4.0](LICENSE) 许可证。

通过提交PR，您同意：
- 您拥有贡献内容的权利
- 您的贡献将在CC BY-SA 4.0下发布
- 您接受项目的行为准则

---

**再次感谢你的贡献！Together, we make information free for everyone!** 🌐

---

© 2026 Democratic Navigation Community | Supported by Weini Securenet LLC
