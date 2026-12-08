return {
    {
        "mason-org/mason.nvim",
        opts = {}
    },
    {
        "mason-org/mason-lspconfig.nvim",
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "html",
                    "cssls",
                    "tailwindcss",
                    "phpactor",
                    "eslint",
                    "ts_ls",
                    "intelephense",
                },
                automatic_installation = true,

                vim.diagnostic.config({
                    virtual_text = true,
                    signs = true,
                    underline = true,
                    update_in_insert = false,
                    severity_sort = true,
                })

            })
        end
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            {"antosha417/nvim-lsp-file-operations",config=true},
        },
        config = function()
            local lspconfig = require("lspconfig")
            local cmp_nvim_lsp = require("cmp_nvim_lsp")
            local keymap = vim.keymap
            local opts = {noremap = true, silent =true }

            local on_attach = function(client, bufnr)
                opts.buffer = bufnr

                opts.desc = "See available code options"
                keymap.set({'n', 'v'},"<leader>ca", vim.lsp.buf.code_action,opts)

                opts.desc = "Show documentation for whats under the cursor"
                keymap.set('n',"K", vim.lsp.buf.hover,opts)

            end

            local capabilities = cmp_nvim_lsp.default_capabilities()

            lspconfig['html'].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig['cssls'].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig['tailwindcss'].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
            lspconfig['cssls'].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
            lspconfig['phpactor'].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })

            lspconfig['ts_ls'].setup({
                on_attach = on_attach,
            })
            lspconfig['eslint'].setup({
                on_attach = on_attach,
            })

            lspconfig['intelephense'].setup({
                on_attach = on_attach,
            })

            -- Python
            lspconfig['pyright'].setup({
                capabilities = capabilities,
                on_attach = on_attach,
            })
        end

    },
}

