return {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
        "hrsh7th/cmp-buffer",        -- source for text in buffer
        "hrsh7th/cmp-path",          -- source for file system paths
        "L3MON4D3/LuaSnip",          -- snippet engine
        "saadparwaiz1/cmp_luasnip",  -- snippet completion source
        "rafamadriz/friendly-snippets", -- useful snippets (includes JS, TS, PHP, etc)
        "onsails/lspkind.nvim",      -- vs-code like pictograms
    },
    config = function()
        local cmp = require("cmp")
        local luasnip = require("luasnip")
        local lspkind = require("lspkind")

        -- load vscode style snippets (friendly-snippets covers many languages including JS/TS/PHP)
        require("luasnip.loaders.from_vscode").lazy_load()

        -- Laravel PHP snippet extensions
        require("luasnip").filetype_extend("php", { "html", "phpdoc", "blade" })
        require("luasnip").filetype_extend("blade", { "html" })

        -- React snippet extensions: treat javascriptreact and typescriptreact as js/ts
        require("luasnip").filetype_extend("javascriptreact", { "javascript", "html" })
        require("luasnip").filetype_extend("typescriptreact", { "typescript", "html" })

        cmp.setup({
            completion = {
                completeopt = "menu,menuone,preview,noselect",
            },
            snippet = {
                expand = function(args)
                    luasnip.lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ["<C-k>"] = cmp.mapping.select_prev_item(),
                ["<C-j>"] = cmp.mapping.select_next_item(),
                ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                ["<C-f>"] = cmp.mapping.scroll_docs(4),
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<C-e>"] = cmp.mapping.abort(),
                ["<CR>"] = cmp.mapping.confirm({ select = false }),
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" },
                { name = "luasnip" },
                { name = "buffer" },
                { name = "path" },
                { name = "cmp_luasnip" },
                { name = "nvim_lsp_signature_help" },  -- optional, useful for React functions
            }),
            formatting = {
                format = lspkind.cmp_format({
                    maxwidth = 50,
                    ellipsis_char = "...",
                }),
            },
        })
    end,
}

