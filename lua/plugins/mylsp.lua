return {
    "neovim/nvim-lspconfig",
    dependencies = {
        'saghen/blink.cmp',
    },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities()
      })
      vim.lsp.enable({"clangd", "lua_ls", "pyright"})
      vim.diagnostic.config({
        virtual_text = {
          prefix = '●',
          spacing = 2,
          severity = { min = vim.diagnostic.severity.WARN },
        },
        signs = false,
        update_in_insert = true,
        underline = true,
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          -- source = "always",
          header = "",
          prefix = "",
        },
      })

    end,
}
