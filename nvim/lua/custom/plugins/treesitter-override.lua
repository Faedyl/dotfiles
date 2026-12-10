-- ~/.config/nvim/lua/custom/plugins/treesitter-override.lua
return {
  'nvim-treesitter/nvim-treesitter',
  opts = function(_, opts)
    -- Ensure the highlight.disable table exists before trying to modify it
    if not opts.highlight.disable then
      opts.highlight.disable = {}
    end

    -- Now, safely add 'tex' to the list of disabled filetypes
    vim.list_extend(opts.highlight.disable, { 'tex' })
  end,
}
