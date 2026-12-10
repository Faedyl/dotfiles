return {
  "nvimtools/none-ls.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = { "jay-babu/mason-null-ls.nvim" },
  config = function()
    local mason_null_ls = require("mason-null-ls")

    mason_null_ls.setup({
      -- List of tools to automatically install and set up
      ensure_installed = {
        "eslint_d",
      },
      -- This tells mason-none-ls to automatically configure none-ls
      automatic_setup = true,
    })
  end,
}
