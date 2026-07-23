return {
  "neovim/nvim-lspconfig",
  lazy = false,
  config = function()
    local status_ok, lspconfig = pcall(require, "lspconfig")
    if status_ok then
      lspconfig.clangd.setup({})
    else
      -- 如果 Neovim 版本较新，也可以用下面的新写法 (取消注释)
      -- vim.lsp.config.clangd.setup({})
      -- vim.lsp.enable("clangd")
    end
    -- 显示内联诊断信息
    vim.diagnostic.config({
      virtual_text = {
        prefix = "●", -- 错误图标
        spacing = 4,   -- 和代码的间距
      },
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
    })
  end,
}
