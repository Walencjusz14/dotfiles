return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  cmd = "Obsidian",
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false,

    workspaces = {
      { name = "vault", path = "~/Vault" },
    },

    -- nowe notatki do korzenia vaulta
    new_notes_location = "notes_subdir",

    -- nazwa pliku = tytuł notatki, bez tytułu -> timestamp
    note_id_func = function(title)
      if title ~= nil and title ~= "" then
        return title
      end
      return tostring(os.time())
    end,

    -- nie ruszaj frontmattera (Bases / Dataview z niego korzystają)
    frontmatter = { enabled = false },

    daily_notes = {
      folder = "96_Daily",
      date_format = "YYYY-MM-DD",
      template = "Dzienny Log.md",
      workdays_only = false,
    },

    templates = {
      folder = "98_Templates",
    },

    attachments = {
      folder = "97_Attachments",
    },

    -- zmień, jeśli używasz innego pickera:
    -- "fzf-lua", "snacks.picker", "mini.pick"
    picker = {
      name = "telescope.nvim",
    },

    -- ustaw na false, jeśli dołożysz render-markdown.nvim
    ui = {
      enable = false,
    },
  },
  keys = {
    { "<leader>on", "<cmd>Obsidian new<cr>",          desc = "Nowa notatka" },
    { "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Otwórz notatkę" },
    { "<leader>os", "<cmd>Obsidian search<cr>",       desc = "Szukaj w notatkach" },
    { "<leader>ot", "<cmd>Obsidian today<cr>",        desc = "Dzisiejsza daily" },
    { "<leader>ob", "<cmd>Obsidian backlinks<cr>",    desc = "Backlinki" },
    { "<leader>ol", "<cmd>Obsidian links<cr>",        desc = "Linki w notatce" },
    { "<leader>og", "<cmd>Obsidian tags<cr>",         desc = "Tagi" },
    { "<leader>or", "<cmd>Obsidian rename<cr>",       desc = "Zmień nazwę (+linki)" },
    { "<leader>op", "<cmd>Obsidian paste_img<cr>",    desc = "Wklej obrazek" },
  },
}
