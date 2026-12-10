return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'hrsh7th/cmp-nvim-lsp',
    'hrsh7th/nvim-cmp',
  },
  config = function()
    -- 1. Setup Mason (must be first)
    require('mason').setup()

    -- 2. Prepare Capabilities
    local capabilities = require('cmp_nvim_lsp').default_capabilities()
    local lspconfig = require 'lspconfig'

    -- 3. MANUAL PATH CALCULATION (Safe & Robust)
    -- We find the path manually to avoid crashing if Mason hasn't installed it yet.
    local mason_registry_path = vim.fn.stdpath 'data' .. '/mason/packages'
    local vue_language_server_path = mason_registry_path .. '/vue-language-server/node_modules/@vue/language-server'

    -- Validate that the path actually exists before we try to use it
    if vim.fn.isdirectory(vue_language_server_path) == 0 then
      vue_language_server_path = nil
    end

    -- 4. Setup Mason-LSPConfig
    require('mason-lspconfig').setup {
      ensure_installed = { 'volar', 'ts_ls', 'tailwindcss' },

      -- HANDLERS go INSIDE setup() now
      handlers = {
        -- Default handler (for tailwindcss, etc.)
        function(server_name)
          lspconfig[server_name].setup { capabilities = capabilities }
        end,

        -- TypeScript Handler
        ['ts_ls'] = function()
          local plugins = {}
          if vue_language_server_path then
            table.insert(plugins, {
              name = '@vue/typescript-plugin',
              location = vue_language_server_path,
              languages = { 'javascript', 'typescript', 'vue' },
            })
          end

          lspconfig.ts_ls.setup {
            capabilities = capabilities,
            init_options = {
              plugins = plugins,
            },
            filetypes = { 'javascript', 'typescript', 'vue' },
          }
        end,

        -- Volar Handler
        ['volar'] = function()
          lspconfig.volar.setup {
            capabilities = capabilities,
            init_options = {
              vue = {
                hybridMode = true,
              },
            },
          }
        end,
      },
    }
  end,
}
