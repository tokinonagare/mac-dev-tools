# 🛠 macOS 前端开发效率工具箱

日常开发中高频使用的 CLI 工具一键安装指南。每个工具都经过实战检验，专门为 **React + TypeScript + Less** 前端项目优化。

## 📦 快速安装

```bash
# 一句话装全部
brew install sd bat fzf ripgrep fd jq gh glab lazygit
```

## 🧰 工具清单

### 1. `sd` — 语义化查找替换

比 `sed` 更安全、更直观的 find & replace。

```bash
# 批量改 CSS 类名
sd 'oldClassName' 'newClassName' src/**/*.less

# 支持正则
sd '\bpx-(\d+)\b' 'sp-$1' src/pages/**/*.tsx
```

### 2. `bat` — 语法高亮文件预览

替代 `cat`，带行号 + 语法高亮 + Git 集成。

```bash
# 看指定行范围
bat src/routes/routes.tsx --line-range 10:30

# 配合 CI 报错定位
bat src/pages/AwardList/index.tsx -l tsx
```

### 3. `fzf` — 模糊文件搜索

交互式搜索，在终端里快速定位文件和代码。

```bash
# 搜索文件名
fd -t f | fzf

# 搜索代码后交互过滤
rg 'className' --type ts | fzf
```

### 4. `ripgrep (rg)` — 极速代码搜索

比 `grep` 快 10x，默认忽略 `.gitignore` 里的文件。

```bash
# 按文件类型搜索
rg 'useEffect' --type ts

# 只看文件名
rg -l 't\(.*:' --type ts

# 排除 node_modules
rg 'TODO' --glob '!node_modules'
```

### 5. `fd` — 快速文件查找

比 `find` 快得多，语法更友好。

```bash
# 找 Less 文件
fd --ext less

# 找特定组件
fd AwardList

# 排除目录
fd --type f --exclude node_modules
```

### 6. `jq` — JSON 命令行处理

调试 API 响应、处理配置文件必备。

```bash
# 格式化 JSON
curl https://api.example.com/data | jq .

# 提取特定字段
cat package.json | jq '.scripts'
```

---

## 🧰 Git 平台工具

### 7. `gh` — GitHub CLI (已装)

管理 GitHub 仓库、Issue、PR、Actions。

```bash
# 创建仓库（就像刚才那样）
gh repo create tokinonagare/my-repo --public

# 查看 PR 列表
gh pr list

# 创建 PR
gh pr create --title "feat: xxx" --body "描述"

# 查看 CI 状态
gh run list
```

### 8. `glab` — GitLab CLI

与 `gh` 对标，管理 GitLab 项目、MR、Pipeline。适合公司自建 GitLab。

```bash
# 登录公司 GitLab
glab auth login

# 创建 Merge Request（替代那串长长的 SSH 命令）
glab mr create --title "feat: xxx" --description "描述" --target-branch dev

# 查看 MR 列表
glab mr list

# 查看 Pipeline 状态
glab ci status

# 查看 CI 日志
glab ci view
```

> 💡 对比：项目里创建 MR 原本要写：
> ```bash
> GIT_SSH_COMMAND="ssh -o ConnectTimeout=10" git push origin <branch> -o merge_request.create -o merge_request.target=dev
> ```
> 用 `glab` 只需：
> ```bash
> git push origin <branch> && glab mr create --target-branch dev
> ```

### 9. `lazygit` — Git TUI 终端界面

交互式 Git 客户端，告别记命令。

```bash
# 在项目目录直接启动
lazygit
```

支持：
- 可视化 **暂存/取消暂存** 文件
- 交互式 **rebase** 挑选提交
- 分支切换、合并、冲突解决
- 可视化的 **Stash** 管理
- 鼠标操作 + 快捷键

调试 API 响应、处理配置文件必备。

```bash
# 格式化 JSON
curl https://api.example.com/data | jq .

# 提取特定字段
cat package.json | jq '.scripts'
```

## 🎯 项目场景实战

### Figma 设计还原

```bash
# 1. 从 Figma 拿结构化数据
# → mcp: Figma Desktop_get_figma_data

# 2. 批量改样式 token
sd '#1890ff' 'var(--primary)' src/**/*.less

# 3. 验证还原度
bat src/pages/xxx/index.less --line-range 1:50
```

### 代码迁移 / 重构

```bash
# 1. 找到所有待改位置
rg 'oldPattern' --type ts

# 2. 批量替换
sd 'oldPattern' 'newPattern' src/**/*.tsx

# 3. 检查剩余
rg 'oldPattern' --type ts | fzf
```

### 排查 Bug

```bash
# 1. 搜索相关代码
rg 'handleSubmit' -C 5

# 2. 用 bat 细看
bat src/pages/AwardList/index.tsx -l tsx

# 3. 查类型定义
fd index.d.ts | fzf
```

## ⚙️ 配合 Pi Agent 使用

在对话中通过 `bash()` 直接调用这些工具：

```
bash("rg 'useEffect' --type ts")
bash("bat src/routes/routes.tsx --line-range 1:20")
bash("sd 'old' 'new' src/**/*.less")
```

## 📝 补充：项目现有工具链

| 用途 | 工具 |
|---|---|
| 构建 | Vite 5 + SWC |
| 样式 | Less + postcss-pxtorem |
| 检查 | Biome + Prettier + TypeScript |
| 测试 | Vitest + Playwright + React Testing Library |
| 死代码 | Knip |
| Git 钩子 | Husky |
| Mock 数据 | Mock.js + vite-plugin-mock |
