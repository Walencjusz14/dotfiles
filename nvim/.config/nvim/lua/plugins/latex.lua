return {
  {
    "lervag/vimtex",
    -- vimtex loads lazily on its own; lazy-loading it breaks inverse search.
    lazy = false,
    init = function()
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_quickfix_mode = 0
    end,
  },

  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local i = ls.insert_node
      local rep = require("luasnip.extras").rep
      local fmt = require("luasnip.extras.fmt").fmt

      -- Update repeated nodes (e.g. \end{...}) while typing.
      ls.setup({
        update_events = "TextChanged,TextChangedI",
      })

      -- `body_prefix` is literal text placed before the cursor inside the
      -- environment (e.g. "\item " for lists). It must not contain braces.
      local function env_snippet(trigger, environment, body_prefix)
        return s(trigger, fmt(
          "\\begin{{{}}}\n    " .. (body_prefix or "") .. "{}\n\\end{{{}}}\n",
          {
            i(1, environment),
            i(2),
            rep(1),
          }
        ))
      end

      ls.add_snippets("tex", {
        env_snippet("beg", "environment"),
        env_snippet("itemize", "itemize", "\\item "),
        env_snippet("enum", "enumerate", "\\item "),
        env_snippet("align", "align"),
        env_snippet("gather", "gather"),
        env_snippet("center", "center"),

        s("sec", fmt("\\section{{{}}}", {
          i(1, "Title"),
        })),

        s("ssec", fmt("\\subsection{{{}}}", {
          i(1, "Title"),
        })),

        s("sssec", fmt("\\subsubsection{{{}}}", {
          i(1, "Title"),
        })),

        s("frac", fmt("\\frac{{{}}}{{{}}}", {
          i(1, "numerator"),
          i(2, "denominator"),
        })),

        s("sqrt", fmt("\\sqrt{{{}}}", {
          i(1, "x"),
        })),

        s("mk", fmt("${}$", {
          i(1),
        })),

        s("dm", fmt([[
\[
    {}
\]
]], {
          i(1),
        })),

        s("eq", fmt([[
\begin{{equation}}
    {}
    \label{{eq:{}}}
\end{{equation}}
]], {
          i(1, "x = y"),
          i(2, "name"),
        })),

        s("fig", fmt([[
\begin{{figure}}[htbp]
    \centering
    \includegraphics[width={}\textwidth]{{{}}}
    \caption{{{}}}
    \label{{fig:{}}}
\end{{figure}}
]], {
          i(1, "0.8"),
          i(2, "filename"),
          i(3, "Caption"),
          i(4, "name"),
        })),

        s("tab", fmt([[
\begin{{table}}[htbp]
    \centering
    \caption{{{}}}
    \label{{tab:{}}}
    \begin{{tabular}}{{{}}}
        {}
    \end{{tabular}}
\end{{table}}
]], {
          i(1, "Caption"),
          i(2, "name"),
          i(3, "cc"),
          i(4, "A & B \\\\"),
        })),

        s("item", fmt("\\item {}", {
          i(1),
        })),

        s("cite", fmt("\\cite{{{}}}", {
          i(1, "reference"),
        })),

        s("ref", fmt("\\ref{{{}}}", {
          i(1, "label"),
        })),

        s("lbl", fmt("\\label{{{}}}", {
          i(1, "name"),
        })),

        s("textbf", fmt("\\textbf{{{}}}", {
          i(1),
        })),

        s("textit", fmt("\\textit{{{}}}", {
          i(1),
        })),

        s("doc", fmt([[
\documentclass{{article}}

\usepackage{{amsmath, amssymb}}
\usepackage{{graphicx}}

\title{{{}}}
\author{{{}}}
\date{{\today}}

\begin{{document}}

\maketitle

{}

\end{{document}}
]], {
          i(1, "Title"),
          i(2, "Author"),
          i(3),
        })),
      })
    end,
  },
}
