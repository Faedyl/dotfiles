
return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" }, -- Loads the plugin right before you save a file
  cmd = { "ConformInfo" },   -- Enables the :ConformInfo command
  opts = {
    formatters_by_ft = {
      -- This maps your Mason PHP-CS-Fixer to PHP files
      php = { "php_cs_fixer" },
    },
    -- This triggers the auto-format on save
    format_on_save = {
      timeout_ms = 3000, -- PHP-CS-Fixer can be slow, give it 3 seconds
      lsp_fallback = true,
    },
  },
}
