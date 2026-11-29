-- https://github.com/epwalsh/obsidian.nvim?tab=readme-ov-file#using-lazynvim
local vault = vim.fn.expand("~/vaults/personal")

return {
  "epwalsh/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  lazy = true,
  cond = function()
    return vim.fn.isdirectory(vault) == 1
  end,
  ft = "markdown",
  -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  event = {
    "BufReadPre " .. vault .. "/*.md",
    "BufNewFile " .. vault .. "/*.md",
  },
  dependencies = {
    -- Required.
    "nvim-lua/plenary.nvim",

    -- see below for full list of optional dependencies 👇
    -- https://github.com/epwalsh/obsidian.nvim?tab=readme-ov-file#plugin-dependencies
    "hrsh7th/nvim-cmp",
    -- "nvim-telescope/telescope.nvim",
    "nvim-treesitter",
  },
  opts = {
    ui = { enable = false }, -- render-markdown handles note rendering.
    workspaces = {
      {
        name = "personal",
        path = vault,
      },
      -- {
      --   name = "work",
      --   path = "~/vaults/work",
      -- },
    },

    -- see below for full list of options 👇
  },
}
