# Neovim 键位速查表

> 依据实测 keymap 生成（nvim 0.12.6 / LazyVim 16.0.0 / 2026-11）。
> 未出现在本表中的按键即没有被映射。`<leader>` = 空格，`<localleader>` = `\`。

## 项目自定义

| 按键 | 模式 | 来源 | 功能 |
|---|---|---|---|
| `<leader>yz` | n, x | `yazi.lua` | 在 yazi 中打开当前文件 |
| `<leader>cw` | n | `yazi.lua` | 在 yazi 中打开工作目录 |
| `<leader>e` | n | Snacks explorer | 文件树（根目录） |
| `<leader>E` | n | Snacks explorer | 文件树（当前目录） |
| `<leader>?` | n | `editing.lua` | buffer 局部键位（which-key） |
| `<leader>bh` | n | `ui.lua` | 上一个 buffer |
| `<leader>bl` | n | `ui.lua` | 下一个 buffer |
| `<leader>bd` | n | `ui.lua` | 关闭 buffer |
| `<leader>bo` | n | `ui.lua` | 关闭其他 buffer |
| `<leader>bp` | n | `ui.lua` | 选择 buffer |
| `<leader>bc` | n | `ui.lua` | 选择并关闭 buffer |
| `<leader>fm` | n, x | `formatter.lua` | 格式化 buffer |
| `<leader>aa` | n, x | `codecompanion.lua` | 开关 CodeCompanion 聊天 |
| `ga` | x | `codecompanion.lua` | 将选中内容加入当前聊天 |

## DAP 调试（`dap.lua`）

| 按键 | 功能 |
|---|---|
| `<leader>dB` | 切换断点 |
| `<leader>dc` | 启动 / 继续 |
| `<leader>di` | 步入 |
| `<leader>do` | 步过 |
| `<leader>dO` | 步出 |
| `<leader>dt` | 终止 |
| `<leader>dr` | 打开 REPL |
| `<leader>du` | 开关 DAP UI |

已配置的 launch 类型：Python（`Launch file`，自动找 `.venv`/`venv`）、C/C++（`Launch file`、`Attach to process`）、Rust（rustaceanvim 自动加载）。

## LazyVim 默认（实测）

### 文件 / 搜索

| 按键 | 功能 |
|---|---|
| `<leader><leader>` | 查找文件（根目录） |
| `<leader>/` | 全文搜索（根目录） |
| `<leader>,` | 切换 buffer |
| `<leader>.` | 打开 scratch buffer |
| `<leader>:` | 命令历史 |
| `` <leader>` `` | 切换到上一个 buffer |
| `<leader>ff` | 查找文件（根目录） |
| `<leader>fF` | 查找文件（当前目录） |
| `<leader>fg` | 只用 git 跟踪的文件 |
| `<leader>fr` / `<leader>fR` | 最近文件（根目录 / 当前目录） |
| `<leader>fb` / `<leader>fB` | buffer（项目 / 全部） |
| `<leader>fe` / `<leader>fE` | 文件树（根目录 / 当前目录） |
| `<leader>fp` | 项目列表 |
| `<leader>fc` | 打开配置文件 |
| `<leader>fn` | 新建文件 |
| `<leader>ft` / `<leader>fT` | 终端（根目录 / 当前目录） |

### 代码 / LSP

| 按键 | 功能 |
|---|---|
| `<leader>cf` | 格式化（buffer） |
| `<leader>cF` | 格式化注入语言 |
| `<leader>ca` | 代码操作 |
| `<leader>cd` | 当前行诊断 |
| `<leader>cm` | Mason |
| `<leader>cs` / `<leader>cS` | 符号 / LSP 面板（Trouble） |
| `gd` | 跳转定义 |
| `gr` | 引用 |
| `gI` | 实现 |
| `gy` | 类型定义 |
| `gD` | 声明 |
| `K` | hover |
| `gK` / `<C-k>`(i) | 签名帮助 |
| `<leader>cr` | 重命名 |
| `<leader>cl` | LSP 信息 |
| `<C-s>` (i, x, n, s) | 保存文件 |

### Git

| 按键 | 功能 |
|---|---|
| `<leader>gs` | Git status |
| `<leader>gl` / `<leader>gL` | Git log（根目录 / 当前目录） |
| `<leader>gb` | 当前行 blame |
| `<leader>gf` | 当前文件历史 |
| `<leader>gd` | Git diff（hunk 视图） |
| `<leader>gD` | 对比 origin |
| `<leader>gB` / `<leader>gY` | 在浏览器打开 / 复制链接 |
| `<leader>gS` | Git stash |
| `<leader>gi` / `<leader>gI` | GitHub issues（open / all） |
| `<leader>gp` / `<leader>gP` | GitHub PR（open / all） |

### 搜索（Snacks picker）

| 按键 | 功能 |
|---|---|
| `<leader>sr` | 全局搜索替换 |
| `<leader>sg` / `<leader>sG` | 全文搜索（根目录 / 当前目录） |
| `<leader>sw` / `<leader>sW` | 光标词 / 选区（根目录 / 当前目录） |
| `<leader>s"` | 寄存器 |
| `<leader>s/` | 搜索历史 |
| `<leader>sB` | 在打开的 buffer 中搜索 |
| `<leader>sC` | 命令 |
| `<leader>sD` | buffer 诊断 |
| `<leader>sH` | 高亮组 |
| `<leader>sM` | man pages |
| `<leader>sa` | autocmd |
| `<leader>sb` | buffer 行 |
| `<leader>sc` | 命令历史 |
| `<leader>sd` | 诊断 |
| `<leader>sh` | 帮助 |
| `<leader>si` | 图标 |
| `<leader>sj` | jumplist |
| `<leader>sk` | keymap |
| `<leader>sl` | location list |
| `<leader>sm` | marks |
| `<leader>sq` | quickfix |
| `<leader>st` / `<leader>sT` | TODO |
| `<leader>su` | undo 树 |
| `<leader>sR` | 恢复上次搜索 |
| `<leader>sn` + 子键 | noice 通知（`sna`/`snh`/`snl`/`snd`/`snt`） |

### UI 开关

| 按键 | 功能 |
|---|---|
| `<leader>uf` / `<leader>uF` | 自动格式化（全局 / 当前 buffer） |
| `<leader>us` | 拼写检查 |
| `<leader>uw` | 自动换行 |
| `<leader>uL` / `<leader>ul` | 相对行号 / 行号 |
| `<leader>ud` | 诊断显示 |
| `<leader>uc` | conceallevel |
| `<leader>ub` | 暗色背景 |
| `<leader>uD` | dim 模式 |
| `<leader>uA` | tabline |
| `<leader>uC` | 配色方案 |
| `<leader>uG` | git signs |
| `<leader>ua` | 动画 |
| `<leader>ug` | 缩进线 |
| `<leader>uS` | smoothscroll |
| `<leader>uh` | inlay hints |
| `<leader>uz` / `<leader>uZ` / `<leader>wm` | zen 模式 / 缩放模式 |
| `<leader>ur` | 清搜索高亮 / 刷新 diff |
| `<leader>ui` / `<leader>uI` | 光标位置信息 / Treesitter 树 |
| `<leader>up` | mini.pairs |
| `<leader>un` | 关闭全部通知 |
| `<leader>uT` | Treesitter 高亮 |

### Trouble / 诊断

| 按键 | 功能 |
|---|---|
| `<leader>xx` / `<leader>xX` | 诊断面板（全局 / 当前 buffer） |
| `<leader>xl` / `<leader>xq` | location list / quickfix |
| `<leader>xL` / `<leader>xQ` | 同上，Trouble 视图 |
| `<leader>xt` / `<leader>xT` | TODO / TODO+FIX |

### buffer / 会话 / 窗口

| 按键 | 功能 |
|---|---|
| `<leader>bb` | 切换 buffer |
| `<leader>bD` | 关闭 buffer 和窗口 |
| `<leader>bi` / `<leader>bP` / `<leader>br` | 关闭不可见 / 非固定 / 右侧 buffer |
| `<leader>bj` | 选择 buffer |
| `<leader>qs` / `<leader>ql` / `<leader>qS` | 恢复会话 / 上次会话 / 选择会话 |
| `<leader>qd` | 不保存当前会话 |
| `<leader>qq` | 全部退出 |
| `<leader>-` / `<leader>\|` | 水平 / 垂直分屏 |
| `<leader>wd` | 关闭窗口 |
| `<leader><tab><tab>` | 新建标签页 |
| `<leader><tab>]` / `<leader><tab>[` | 下一个 / 上一个标签 |
| `<leader><tab>d` / `o` / `f` / `l` | 关闭 / 关闭其他 / 第一个 / 最后一个标签 |
| `<leader>l` / `<leader>L` | Lazy / LazyVim 更新日志 |
| `<leader>n` | 通知历史 |
| `<leader>S` / `<leader>K` | 选择 scratch buffer / keywordprg |

### 移动与编辑

| 按键 | 模式 | 功能 |
|---|---|---|
| `s` | n, x, o | Flash 跳转 |
| `S` | n, x, o | Flash Treesitter 跳转 |
| `r` | o | 远程 Flash |
| `R` | o, x | Treesitter 搜索 |
| `<C-space>` | n, x, o | Treesitter 增量选择 |
| `<M-j>` / `<M-k>` | n, i, x | 下移 / 上移当前行或选区 |
| `gc` | n, x | 注释 |
| `gx` | x | 用系统程序打开光标下的路径 |
| `gra` | x | 代码操作 |
| `<Esc>` (i) | i | 退出插入并清除搜索高亮 |
| `<C-s>` (i, x) | i, x | 保存 |

### Treesitter textobjects

| 按键 | 模式 | 功能 |
|---|---|---|
| `af` / `if` | x, o | 外层 / 内层函数 |
| `ac` / `ic` | x, o | 外层 / 内层类 |
| `]f` / `[f` | n, x, o | 下一个 / 上一个函数 |
| `]c` / `[c` | n, x, o | 下一个 / 上一个类 |
| `]n` / `[n` | x | 下一个 / 上一个节点 |
| `]N` / `[N` | x | 下一个 / 上一个同级节点 |
| `<leader>sp` | n | 与上一个参数交换位置 |

### mini.surround / mini.ai

| 按键 | 模式 | 功能 |
|---|---|---|
| `sa` + 文本对象 + 字符 | n, x | 添加包围 |
| `sd` + 字符 | n | 删除包围 |
| `sr` + 旧 + 新 | n | 替换包围 |
| `sf` / `sF` | n, o | 找右侧 / 左侧包围 |
| `sfl` / `sfn` (同 `sFl` / `sFn`) | n, o | 上一个 / 下一个 |
| `an` / `al` / `in` / `il` | x, o | 下一个 / 上一个文本对象（mini.ai） |
| `g[` / `g]` | x, o | 向左 / 向右移动“around” |

## 已知冲突（待处理）

| 按键 | 现象 |
|---|---|
| `<leader>sn` | 被 noice 的通知组占用，`treesitter.lua` 里定义的「下一个参数交换」永远不触发（只有 `<leader>sp` 生效） |
| `<leader>e` / `<leader>E` | 被 Snacks explorer 占用；`editing.lua` 里的 neo-tree 键位永远不触发（neo-tree 实际不可达） |
| `<leader>gg` | LazyVim 16 没有该映射（旧文档里的 lazygit 入口不存在） |
| `]h` / `<leader>gh*` | 当前配置没有 gitsigns hunk 键位；只有 `<leader>gd` 的 diff 视图 |
