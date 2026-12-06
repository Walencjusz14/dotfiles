return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  opts = {
    formatters_by_ft = { go = { "goimports", "gofmt" } },
    format_on_save = function(bufnr)
      if vim.bo[bufnr].filetype ~= "go" then return end
      return { timeout_ms = 500 }
    end,
  },
}
