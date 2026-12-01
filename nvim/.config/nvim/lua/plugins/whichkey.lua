-- Shows available keymaps (using their `desc`) after pressing <leader> etc.
return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "Find" },
        { "<leader>s", group = "Splits" },
        { "<leader>h", group = "Git hunks" },
        { "<leader>t", group = "Toggle" },
        { "<leader>a", group = "Claude Code" },
      },
    },
  },
}
