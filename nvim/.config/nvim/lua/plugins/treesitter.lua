return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      require("nvim-treesitter.install").prefer_git = true
      require("nvim-treesitter").setup()

      -- Parsers to install (already installed ones are skipped).
      -- No "latex": vimtex handles TeX syntax itself.
      local parsers = {
        "bash",
        "go",
        "gomod",
        "gosum",
        "bibtex",
        "c",
        "cpp",
        "css",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      }
    
      require("nvim-treesitter").install(parsers)

      -- The main branch does not enable highlighting by itself.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          -- Treesitter highlighting would disable vimtex features.
          if vim.bo[args.buf].filetype == "tex" then
            return
          end

          -- pcall: silently skip filetypes without an installed parser.
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr =
              "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
