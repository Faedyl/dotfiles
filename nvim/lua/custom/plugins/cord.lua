return {
  'vyfor/cord.nvim',
  build = ':Cord update',
  event = 'VeryLazy',
  ---@type CordConfig
  opts = {
    editor = {
      tooltip = 'The Superior Virgin Editor',
      -- Animated cat_smooker, square-cropped for the icon slot (Discord does play gif assets
      -- fetched through its external-asset proxy, confirmed on desktop).
      -- Static fallbacks, if you ever want a still instead:
      --   .../cat-smooker-rpc/main/cat_smooker_512.png   (tuned square crop)
      --   .../cat-smooker-rpc/main/cat_smooker_small.gif (portrait, smaller)
      icon = 'https://raw.githubusercontent.com/Niguyonan/cat-smooker-rpc/main/cat_smooker_anim.gif',
    },
    -- cat_smooker is the big image; the filetype icon sits in the corner badge.
    -- Swap this for `view = 'editor'` if you want the cat big with no filetype badge at all.
    display = { swap_icons = true },
    assets = {
      markdown = {
        name = 'Markdown',
        icon = 'markdown',
        tooltip = 'Markdown',
        text = 'editing a markdown file',
        type = 'language',
      },
    },
  },
}
