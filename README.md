# Neovim 配置

基于 [LazyVim](https://github.com/LazyVim/LazyVim) 的个人 Neovim 配置。

## 环境要求

- Neovim 0.13.0（当前验证版本）
- `git`、`curl`、`rg`
- 终端使用 Nerd Font（图标显示）

首次启动时 `lazy.nvim` 会自动安装 `lua/plugins/` 下声明的全部插件。

## 安装

```bash
mv ~/.config/nvim ~/.config/nvim.bak   # 备份已有配置
git clone https://github.com/sophia7320/nvim.git ~/.config/nvim
nvim
```

## 目录结构

```
.
├── init.lua                  # 入口：加载 config.lazy
├── lazy-lock.json            # 插件版本锁定
├── lazyvim.json              # 启用的 LazyVim extras
├── keymaps.md                # 键位速查表
├── colors/
│   └── dms.lua               # 自定义配色
├── lua/
│   ├── config/
│   │   ├── lazy.lua          # lazy.nvim 引导
│   │   ├── options.lua       # 编辑器选项
│   │   └── autocmds.lua      # 自动命令
│   ├── lualine/themes/
│   │   └── dms.lua           # 状态栏主题
│   └── plugins/
│       ├── codecompanion.lua # AI 聊天（DeepSeek）
│       ├── markdown.lua      # Markdown 渲染
│       ├── completion.lua    # blink.cmp 补全
│       ├── lsp.lua           # LSP / lint / mason
│       ├── formatter.lua     # conform.nvim 格式化
│       ├── dap.lua           # 调试
│       ├── rust.lua          # rustaceanvim
│       ├── treesitter.lua    # 语法与 textobjects
│       ├── ui.lua            # bufferline / indent / colorizer
│       ├── editing.lua       # mini.nvim / neo-tree / vim-stay
│       ├── theme.lua         # catppuccin
│       ├── cmake.lua         # cmake-tools
│       ├── codesettings.lua  # LSP 设置编辑
│       ├── venv-selector.lua # Python 虚拟环境
│       ├── yazi.lua          # 文件管理器
│       └── snack.lua         # snacks.nvim 覆盖项
```

## 插件概览

| 用途 | 插件 |
|---|---|
| 基础框架 | `lazy.nvim`、`LazyVim`（extras：`lang.clangd`、`lang.cmake`） |
| 主题 / UI | `catppuccin`、`bufferline.nvim`、`lualine.nvim`、`indent-blankline.nvim`、`nvim-colorizer.lua`、`noice.nvim`、`which-key.nvim` |
| 编辑增强 | `mini.nvim`（pairs / ai）、`mini.surround`、`mini.comment`、`vim-stay` |
| 补全 | `blink.cmp`、`friendly-snippets` |
| 语法 | `nvim-treesitter`、`nvim-treesitter-context`、`nvim-treesitter-textobjects`、`nvim-ts-autotag`、`ts-comments` |
| 文件 / 搜索 | `telescope.nvim`、`neo-tree.nvim`、`yazi.nvim`、`snacks.nvim`、`flash.nvim`、`grug-far.nvim`、`persistence.nvim` |
| 代码智能 | `nvim-lspconfig`、`mason.nvim`、`mason-lspconfig.nvim`、`mason-tool-installer.nvim`、`nvim-lint`、`conform.nvim` |
| 调试 | `nvim-dap`、`nvim-dap-ui`、`nvim-dap-virtual-text`、`mason-nvim-dap.nvim` |
| 语言专项 | `rustaceanvim`、`clangd_extensions.nvim`、`cmake-tools.nvim`、`venv-selector.nvim` |
| AI | `codecompanion.nvim` |
| Markdown | `render-markdown.nvim` |
| Git | `gitsigns.nvim`、`todo-comments.nvim`、`trouble.nvim` |

## 自定义键位

`<leader>` = 空格。完整键位见 [`keymaps.md`](keymaps.md)。

| 按键 | 模式 | 功能 |
|---|---|---|
| `<leader>aa` | n, x | 开关 CodeCompanion 聊天 |
| `ga` | x | 将选中内容加入当前聊天 |
| `<leader>e` / `<leader>E` | n | 文件树（根目录 / 当前文件） |
| `<leader>yz` / `<leader>cw` | n, x / n | 在 yazi 中打开当前文件 / 工作目录 |
| `<leader>bh` / `<leader>bl` | n | 上一个 / 下一个 buffer |
| `<leader>bd` / `<leader>bo` | n | 关闭 buffer / 关闭其他 buffer |
| `<leader>bp` / `<leader>bc` | n | 选择 buffer / 选择并关闭 buffer |
| `<leader>fm` | n, x | 格式化 buffer |
| `<leader>?` | n | buffer 局部键位 |

DAP 键位（`<leader>dB` / `dc` / `di` / `do` / `dO` / `dt` / `dr` / `du`）见 `keymaps.md`。

## AI（CodeCompanion + DeepSeek）

`lua/plugins/codecompanion.lua` 将 `chat`、`inline`、`cmd` 统一指向 `deepseek` 适配器，默认模型为适配器内置的 `deepseek-v4-flash`。

使用前需导出 API key：

```bash
export DEEPSEEK_API_KEY="sk-..."
```

常用操作：

- `<leader>aa` 开关聊天
- 聊天中 `<C-s>`（插入模式）或 `<CR>`（普通模式）发送消息
- 消息里用 `#{buffer}`、`#{selection}`、`#{diagnostics}` 引用编辑器上下文
- 消息里用 `@{agent}` 或 `@{files}` 启用工具调用；按 `gty` 切换审批模式（Ask / Auto / YOLO）
- 聊天中 `ga` 切换适配器/模型，`?` 查看聊天内键位

## Markdown

`render-markdown.nvim` 在 `markdown`、`codecompanion`、`codecompanion_chat_input` 文件类型中启用 buffer 内渲染。Markdown 未配置保存自动格式化。

## 行为说明

- 折叠状态按文件仅在当前开机周期内持久化（`viewdir` 按 `/proc/sys/kernel/random/boot_id` 分目录，启动时清理旧目录）。
- 禁用 netrw，目录浏览交给 yazi / Snacks explorer。
- 通过 SSH 连接时禁用系统剪贴板（`clipboard` 置空）。
- 关闭 swapfile，持久化撤销目录位于 `stdpath("data")/undo`。
- 格式化工具：Lua 用 `stylua`，Python 用 `ruff_format`，JS/TS 用 `prettierd`（回退 `prettier`），C/C++ 用外部 `astyle`。保存时自动格式化（LazyVim 默认开启，可用 `<leader>uf` 切换），也可手动触发 `<leader>fm`；Markdown 未配置格式化器。
- 默认配色 `catppuccin`（透明背景）。
