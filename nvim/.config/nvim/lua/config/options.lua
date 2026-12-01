-- Editor options: change settings here.
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.mouse = "a"

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
-- Fallback only: any 'indentexpr' (filetype indent scripts, treesitter)
-- takes precedence, so this applies just to files without one.
opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "split" -- live preview of :s substitutions

opt.termguicolors = true
opt.background = "dark"
opt.showmode = true -- no statusline plugin, so show the mode here
opt.laststatus = 3
opt.splitright = true
opt.splitbelow = true
opt.confirm = true

-- Undo history persists in stdpath("state")/undo by default.
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.completeopt = { "menu", "menuone", "noselect" }

-- Set the clipboard after startup; detecting the provider can be slow.
vim.schedule(function()
  opt.clipboard = "unnamedplus"
end)

-- Netrw setup (:Lexplore always opens the tree as a left sidebar)
vim.g.netrw_altv = 1        -- "v" in netrw opens the file in a split on the right
vim.g.netrw_liststyle = 3   -- Tree view
vim.g.netrw_banner = 0      -- Hide header banner
vim.g.netrw_winsize = 20    -- Sidebar width (20%)
