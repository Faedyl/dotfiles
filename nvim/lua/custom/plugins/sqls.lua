-- ~/.config/nvim/lua/custom/plugins/sqls.lua

return {
  'nanotee/sqls.nvim',
  dependencies = { 'neovim/nvim-lspconfig' },
  ft = { 'sql' },
  config = function()
    require('lspconfig').sqls.setup {
      settings = {
        sqls = {
          -- This is your database connection from before
          connections = {
            {
              driver = 'mysql',
              dataSourceName = 'root:impro123d@tcp(localhost:3306)/',
            },
          },

          -- ADD THIS NEW SECTION FOR FORMATTING
          formatter = {
            uppercase = true,
            indentSize = 2,
          },
        },
      },
    }
  end,
}
