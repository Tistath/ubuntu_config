-- ~/.config/nvim/init.lua

-- 基础设置
vim.opt.tabstop = 8
vim.opt.softtabstop = 8
vim.opt.shiftwidth = 8
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- 键位映射
vim.keymap.set("n", "j", "h", { noremap = true, silent = true })
vim.keymap.set("n", "k", "j", { noremap = true, silent = true })
vim.keymap.set("n", "l", "k", { noremap = true, silent = true })
vim.keymap.set("n", ";", "l", { noremap = true, silent = true })
vim.keymap.set("n", "'", ":", { noremap = true, silent = true })
vim.keymap.set("v", "j", "h", { noremap = true, silent = true })
vim.keymap.set("v", "k", "j", { noremap = true, silent = true })
vim.keymap.set("v", "l", "k", { noremap = true, silent = true })
vim.keymap.set("v", ";", "l", { noremap = true, silent = true })
vim.keymap.set("o", "j", "h", { noremap = true, silent = true })
vim.keymap.set("o", "k", "j", { noremap = true, silent = true })
vim.keymap.set("o", "l", "k", { noremap = true, silent = true })
vim.keymap.set("o", ";", "l", { noremap = true, silent = true })
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })

-- 切换到左侧窗口（文件树）
vim.keymap.set("n", "<C-j>", "<C-w>h", { noremap = true, silent = true })

-- 切换到右侧窗口（编辑区）
vim.keymap.set("n", "<C-;>", "<C-w>l", { noremap = true, silent = true })

-- 加载 lazy.nvim
require("config.lazy")

-- 修复 :: 的缩进和高亮问题
vim.api.nvim_create_autocmd("FileType", {
  pattern = "cpp",
  callback = function()
    -- 让 : 不触发缩进
    vim.bo.cinkeys = "0{,0},0),:,0#,!^F,o,O,e"
    -- 让 :: 被正确识别
    vim.bo.cinwords = "if,else,while,do,for,switch"
  end,
})

-- 自动打开tree
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    if vim.fn.isdirectory(vim.fn.expand("%")) then
      require("nvim-tree.api").tree.open()
    end
  end,
})

-- 快捷使用终端
vim.keymap.set("n", "<C-t>", ":split | terminal<CR>", { noremap = true, silent = true })

-- 开启光标闪烁
vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait500-blinkoff200-blinkon300"

-- 开启平滑滚动（让光标移动更流畅）
vim.opt.cursorline = true

vim.keymap.set("n", "<Space>o", function()
    vim.fn.jobstart({"xdg-open", vim.fn.expand("%:p")})
end, { noremap = true, silent = true })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    vim.keymap.set("n", "<Space>gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "跳转定义" })
    vim.keymap.set("n", "<Space>gr", vim.lsp.buf.references, { buffer = bufnr, desc = "查找引用" })
    vim.keymap.set("n", "<Space>rn", vim.lsp.buf.rename, { buffer = bufnr, desc = "重命名" })
  end,
})

vim.opt.completeopt = "menu,menuone,noselect"
