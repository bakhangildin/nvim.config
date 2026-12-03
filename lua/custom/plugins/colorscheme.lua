return {
  {
    "tjdevries/colorbuddy.nvim",
    commit = "8b968581e5c19d22a861d5f3fe5dbd83394fa681",
    enabled = false,
    config = function()
      vim.cmd.colorscheme "gruvbuddy"

      local bg = "#222222"
      vim.api.nvim_set_hl(0, "Normal", { bg = bg, fg = "#dddddd" })
      vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#303030" })
      vim.api.nvim_set_hl(0, "LineNr", { bg = bg })
      vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#181818" })
      vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { link = "DiagnosticUnnecessary" })
    end,
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    enabled = false,
    config = function()
      require("tokyonight").setup({
        style = "storm",
        -- light_style = "dark",
        transparent = true,
        terminal_colors = false,
        styles = {
          comments = { italic = false },
          keywords = { italic = false },
        },
        lualine_bold = true,
        on_colors = function(colors)
          colors["border"] = "white"
          colors["fg_gutter"] = "#75798a"
        end
      })
      vim.cmd("colorscheme tokyonight")
    end,
  },
  {
    "blazkowolf/gruber-darker.nvim",
    commit = "a2dda61d9c1225e16951a51d6b89795b0ac35cd6",
    priority = 1000,
    enabled = false,
    config = function()
      require("gruber-darker").setup({
        bold = false,
        invert = {
          signs = false,
          tabline = false,
          visual = false,
        },
        italic = {
          strings = false,
          comments = false,
          operators = false,
          folds = true,
        },
        undercurl = true,
        underline = true,
      })
      vim.cmd([[colorscheme gruber-darker]])
      -- local search_colors = vim.api.nvim_get_hl(0, { name = "Search" })
      -- search_colors.fg = "#000000"
      -- vim.api.nvim_set_hl(0, "Cursor", search_colors)
      -- vim.api.nvim_set_hl(0, "lCursor", search_colors)
      -- vim.api.nvim_set_hl(0, "CursorIM", search_colors)
      -- vim.api.nvim_set_hl(0, "TermCursor", search_colors)
    end,
  }
}
