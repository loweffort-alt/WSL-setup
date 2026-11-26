return {
  "jonroosevelt/gemini-cli.nvim",
  -- El plugin se configura solo (plugin/gemini.vim) y define estos atajos
  keys = {
    { "<leader>og", mode = "n", desc = "Toggle Gemini CLI" },
    { "<leader>sg", mode = "v", desc = "Send selection to Gemini" },
  },
}
