
return{
    "nvim-treesitter/nvim-treesitter", 
    branch = 'master', 
    lazy = false, 
    build = ":TSUpdate",
    config = function()
        local sitter = require("nvim-treesitter.configs")
        sitter.setup({
            ensure_installed = {
                "lua",
                "php",
                "vim",
                "vimdoc",
                "query",
                "javascript",
                "html",
                "css",
                "scss",
                "phpdoc",
            },
            auto_install = true,
            highlight = {enable = true},
            indent = {enable = true},

            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<leader>ss",
                    node_incremental = "<leader>si",
                    node_decremental = "<leader>sd",
                    scope_incremental = "<leader>sc",
                }    
            },
        })
    end
}
