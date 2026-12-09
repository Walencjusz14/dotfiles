-- Small automatic behaviors.
local group = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Briefly highlight yanked text.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Use two-space indentation for common web/config formats.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = {
    "javascript", "typescript", "javascriptreact", "typescriptreact",
    "json", "yaml", "html", "css", "lua",
  },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- Netrw maps <C-h>/<C-l> in its own buffer; restore window navigation there.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "netrw",
  callback = function(event)
    vim.keymap.set("n", "<C-h>", "<C-w>h", { buffer = event.buf, desc = "Window left" })
    vim.keymap.set("n", "<C-l>", "<C-w>l", { buffer = event.buf, desc = "Window right" })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.conceallevel = 2
  end,
})
