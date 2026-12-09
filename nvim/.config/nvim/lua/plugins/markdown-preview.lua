return {
  "iamcco/markdown-preview.nvim",
  ft = "markdown",
  cmd = { "MarkdownPreview", "MarkdownPreviewToggle" },
  build = "cd app && npm install",
  keys = {
    { "<leader>ov", "<cmd>MarkdownPreviewToggle<cr>", desc = "Podgląd w przeglądarce" },
  },
}
