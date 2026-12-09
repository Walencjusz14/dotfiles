return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = "markdown",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  opts = {},
  keys = {
    { "<leader>om", "<cmd>RenderMarkdown toggle<cr>", desc = "Przełącz renderowanie" },
  },
}
