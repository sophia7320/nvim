vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.cursorlineopt = "number"
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 4
vim.opt.sidescrolloff = 8

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.wrapscan = false

vim.opt.spelllang = { "en", "cjk" }

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.autoread = true
vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.clipboard = "unnamedplus"

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.list = false

vim.g.mapleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.wildignore = { "*.o", "*.a", "__pycache__", ".git" }

vim.opt.swapfile = false
local undodir = vim.fn.stdpath("data") .. "/undo"
vim.fn.mkdir(undodir, "p")
vim.opt.undodir = undodir

if vim.env.SSH_CONNECTION then
    vim.opt.clipboard = ""
end

vim.opt.ttimeoutlen = 0

-- Persist fold state per file for the current boot session only
vim.opt.viewoptions = "folds"
local boot_id = vim.trim(vim.fn.readfile("/proc/sys/kernel/random/boot_id")[1] or "")
if boot_id ~= "" then
    local view_root = vim.fn.stdpath("state") .. "/view"
    local view_path = view_root .. "/" .. boot_id
    vim.fn.mkdir(view_path, "p")
    vim.opt.viewdir = view_path .. "//"

    local uuid = "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
    for _, name in ipairs(vim.fn.readdir(view_root)) do
        if name ~= boot_id and name:match(uuid) and vim.fn.isdirectory(view_root .. "/" .. name) == 1 then
            vim.fn.delete(view_root .. "/" .. name, "rf")
        end
    end
end
