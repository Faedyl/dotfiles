
return {
  "nvim-mini/mini.snippets",
  version = false, -- Use latest features
  dependencies = { "rafamadriz/friendly-snippets" },
  opts = function()
    local gen_loader = require("mini.snippets").gen_loader
    return {
      snippets = {
        -- This loops through your runtimepath (where friendly-snippets lives)
        -- and auto-registers Dart, HTML, Python, etc.
        gen_loader.from_lang(),
      },
    }
  end,
}
