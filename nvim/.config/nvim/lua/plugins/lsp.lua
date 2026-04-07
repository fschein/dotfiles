return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("lspconfig").html.setup({
        capabilities = require("cmp_nvim_lsp").default_capabilities()
      })
    end
  }
}

