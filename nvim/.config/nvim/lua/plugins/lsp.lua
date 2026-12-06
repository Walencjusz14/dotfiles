return {
  -- Mason: installs LSP servers and other tools
  {
    "mason-org/mason.nvim",
    opts = {},
  },

  -- Full Neovim API completion in Lua config files
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },

  -- LSP server configurations
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Advertise nvim-cmp completion capabilities to LSP servers
      local capabilities =
        require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- Lua: the `vim` global etc. are provided by lazydev.nvim
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            workspace = {
              checkThirdParty = false,
            },
          },
        },
      })

      -- C++
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
        },
      })

      -- Go
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            staticcheck = true,
            analyses = {unusedparams = true},
          },
        },
      })

      -- LaTeX
      vim.lsp.config("texlab", {
        settings = {
          texlab = {
            build = {
              onSave = false,
            },
          },
        },
      })

      -- Keymaps available once an LSP server attaches.
      -- Built-in defaults in Neovim 0.11+ (no need to map these):
      --   K   – hover          grr – references
      --   grn – rename         gra – code action
      --   gri – implementation gO  – document symbols
      local group = vim.api.nvim_create_augroup(
        "user_lsp_keymaps",
        { clear = true }
      )

      vim.api.nvim_create_autocmd("LspAttach", {
        group = group,
        callback = function(event)
          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, {
              buffer = event.buf,
              silent = true,
              desc = desc,
            })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>d", vim.diagnostic.open_float, "Line diagnostics")

          map("[d", function()
            vim.diagnostic.jump({ count = -1, float = true })
          end, "Previous diagnostic")

          map("]d", function()
            vim.diagnostic.jump({ count = 1, float = true })
          end, "Next diagnostic")
        end,
      })

      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        severity_sort = true,
        float = {
          border = "rounded",
          source = "if_many",
        },
      })
    end,
  },

  -- Automatically install and enable servers
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = function()
    local is_termux = vim.env.TERMUX_VERSION ~= nil

    -- native binaries: Mason's builds don't run on Termux, use pkg there
    local native = { "lua_ls", "gopls", "clangd", "texlab" }
    -- npm-based: Mason handles these fine everywhere (needs nodejs)
    local npm = {
      "pyright", "ts_ls", "bashls", "jsonls", "yamlls",
      "html", "cssls", "emmet_language_server",
    }

    if is_termux then
      vim.lsp.enable(native)  -- installed via pkg, found on PATH
      return { ensure_installed = npm, automatic_enable = true }
    end

    return {
      ensure_installed = vim.list_extend(vim.deepcopy(native), npm),
      automatic_enable = true,
    }
    end,
  },
}
