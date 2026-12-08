return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- optional, for file icons
    "MunifTanjim/nui.nvim",
  },
  config = function()
    -- Neo-tree setup
    require("neo-tree").setup({
      window = {
        position = "right", -- Can be "left", "right", "top", "bottom"
        width = 40,
      },

      default_component_configs = {
        git_status = {
          symbols = {
            added     = "+",
            modified  = "~",
            deleted   = "-",
            renamed   = "→",
            untracked = "?",
            ignored   = "!",
            unstaged  = "~",
            staged    = "✓",
            conflict  = "⚠",
          },
        },
      },


      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
    })

    -- Global keybinding: Ctrl + B to toggle Neo-tree
    vim.keymap.set('n', '<C-t>', ':Neotree toggle<CR>', { })

  end,
}

