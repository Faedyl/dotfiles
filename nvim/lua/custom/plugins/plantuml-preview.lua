-- plugins/plantuml-preview.lua
return {
  {
    "weirongxu/plantuml-previewer.vim",
    ft = { "plantuml", "puml" },
    dependencies = {
      "tyru/open-browser.vim",
      "aklt/plantuml-syntax",
    },
    init = function()
      -- Dynamically resolve the jar regardless of Homebrew version upgrades
      local jars = vim.fn.glob("/opt/homebrew/Cellar/plantuml/*/libexec/plantuml.jar", false, true)
      if #jars > 0 then
        vim.g["plantuml_previewer#plantuml_jar_path"] = jars[1]
      end

      -- Resolve Graphviz dot executable path
      vim.g["plantuml_previewer#graphviz_dot"] = vim.fn.exepath("dot")
    end,
    keys = {
      { "<leader>pv", "<cmd>PlantumlOpen<cr>", desc = "Open PlantUML Browser Preview" },
      { "<leader>ps", "<cmd>PlantumlSave<cr>", desc = "Save PlantUML Diagram" },
    },
  },
}
