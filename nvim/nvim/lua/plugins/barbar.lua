return {
  "romgrk/barbar.nvim",
  lazy = false,
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- 快捷键
    vim.keymap.set("n", "<Space>bn", ":BufferNext<CR>", { noremap = true, silent = true })
    vim.keymap.set("n", "<Space>bp", ":BufferPrevious<CR>", { noremap = true, silent = true })
    vim.keymap.set("n", "<Space>bc", ":BufferClose<CR>", { noremap = true, silent = true })

    -- 自动着色当前标签
    vim.api.nvim_set_hl(0, "BufferCurrent", { bg = "#3e4a5e", fg = "#ffffff" })
    vim.api.nvim_set_hl(0, "BufferCurrentSign", { bg = "#3e4a5e", fg = "#ffffff" })
  end,
}
