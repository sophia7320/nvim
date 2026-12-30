# 依赖与安装（Arch Linux）

本配置面向 **Arch Linux**，验证环境为 Neovim 0.13.0。迁移到另一台 Arch 时按本文安装依赖即可。

## 一键安装基础依赖

```bash
sudo pacman -S --needed \
  base-devel neovim git curl unzip \
  ripgrep fd tree-sitter-cli \
  nodejs npm python python-pip \
  astyle yazi cmake \
  sqlite file wl-clipboard xclip rustup
```

| 包 | 用途 |
|---|---|
| `neovim` | 编辑器本体（LazyVim 要求 >= 0.11.2；本配置验证于 0.13.0） |
| `base-devel` | `gcc`/`make`，构建 nvim-treesitter 解析器 |
| `git` | lazy.nvim 下载插件（要求 >= 2.19） |
| `curl` | 插件下载、CodeCompanion 请求与健康检查 |
| `unzip` | 插件/工具解压 |
| `ripgrep`、`fd` | 搜索与 picker |
| `tree-sitter-cli` | nvim-treesitter 安装解析器（要求 >= 0.26.1） |
| `nodejs`、`npm`、`python`、`python-pip` | Mason 安装 npm/pip 类语言服务器与工具 |
| `astyle` | C/C++ 格式化（`formatter.lua` 调用） |
| `yazi` | `yazi.lua` 文件管理器命令 |
| `cmake` | CMake 项目与 cmake-tools |
| `sqlite`、`file` | CodeCompanion 健康检查依赖 |
| `wl-clipboard`、`xclip` | Wayland/X11 系统剪贴板 |
| `rustup` | 提供 rust-analyzer（见下） |

可选：

```bash
# Nerd Font 图标（视觉增强）
sudo pacman -S --needed ttf-jetbrains-mono-nerd ttf-nerd-fonts-symbols

# 仅在切换 :colorscheme dms 时需要（默认配色是 catppuccin）
sudo pacman -S --needed dux-shell
```

## Rust 工具链

`lua/plugins/rust.lua` 固定使用 rustup stable 工具链中的 rust-analyzer：

```bash
rustup default stable
rustup component add rust-analyzer rustfmt clippy
```

验证路径存在：

```bash
~/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rust-analyzer --version
```

## 部署配置

```bash
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
git clone https://github.com/sophia7320/nvim.git ~/.config/nvim

# 首次同步插件（首次启动也可自动完成）
nvim --headless "+Lazy! sync" +qa

# 首次启动后 Mason 会按配置自动安装 LSP、格式化/检查工具和 DAP 适配器
nvim
```

Mason 自动安装的内容来自配置：`lua_ls`、`ts_ls`、`pyright`、`clangd`、`neocmake`；`stylua`、`ruff`、`prettierd`、`eslint_d`、`selene`、`clang-format`；`debugpy`、`codelldb`；以及 LazyVim 默认的 `shfmt`、`cmakelang`、`cmakelint`。首次需要联网，可用 `:Mason` 查看进度。

## 运行时环境变量

CodeCompanion 使用 `deepseek` 适配器，必须设置：

```bash
# 写入 ~/.zshrc（或对应 shell 的启动文件）
export DEEPSEEK_API_KEY="sk-..."
```

```bash
source ~/.zshrc
nvim
```

未设置时请求会返回 401 认证错误。

## 可选依赖

- `markitdown`：CodeCompanion 解析 PDF/Office 文档用；缺失时 `:checkhealth codecompanion` 仅告警。
  ```bash
  sudo pacman -S --needed python-pipx
  pipx install markitdown
  ```
- `duxlabs-dev/base46` 与 `dms` 设置文件 `~/.config/dms/settings.json`：仅在使用 `colors/dms.lua`（`:colorscheme dms`）时需要。默认配色为 `catppuccin`，不依赖它们。
- Python 虚拟环境选择与调试需要项目内的 `python` 与 `venv`（`python` 已装）。

## 移植注意

- `lua/plugins/rust.lua` 中的 rust-analyzer 路径硬编码为 `stable-x86_64-unknown-linux-gnu`，x86_64 Arch 有效；迁移到 aarch64 Arch 需改为对应目标三元组路径。
- `lua/config/options.lua` 读取 `/proc/sys/kernel/random/boot_id` 实现按开机周期清理 fold 视图目录，仅限 Linux。
- 配置不包含任何密钥；`DEEPSEEK_API_KEY` 通过环境变量注入。
- 插件版本由 `lazy-lock.json` 锁定；`git clone` 后首次启动需网络。
