-- ~/.config/nvim/lua/plugins/terminal.lua
return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<C-q>]],
        direction = "float",  -- default terminal is floating with Ctrl+q
        size = 15,
        start_in_insert = true,
        insert_mappings = true,
        shade_terminals = true,
        persist_size = false,
      })

    end,
  },
}
