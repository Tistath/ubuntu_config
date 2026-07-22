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
