return {
    {
        "github/copilot.vim",
        lazy = false,
        config = function()
            -- Copilot plugin settings
            vim.g.copilot_no_tab_map = true
            vim.g.copilot_assume_mapped = true
            vim.g.copilot_tab_fallback = ""

            -- Custom Copilot Mapping
            local map = vim.keymap.set
            map("i", "<C-l>", function()
                vim.fn.feedkeys(vim.fn["copilot#Accept"](), "")
            end, {
                desc = "Copilot Accept",
                replace_keycodes = true,
                nowait = true,
                silent = true,
                expr = true,
                noremap = true,
            })
        end,
    },
    {
        "stevearc/conform.nvim",
        event = "BufWritePre", -- uncomment for format on save
        config = function()
            require "configs.conform"
        end,
    },

    -- These are some examples, uncomment them if you want to see them work!
    {
        "neovim/nvim-lspconfig",
        config = function()
            require("nvchad.configs.lspconfig").defaults()
            require "configs.lspconfig"
        end,
    },
    {
        "williamboman/mason.nvim",
        opts = {
            ensure_installed = {
                "lua-language-server",
                "stylua",
                "html-lsp",
                "css-lsp",
                "prettier",
            },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        opts = {
            ensure_installed = {
                "vim",
                "lua",
                "vimdoc",
                "html",
                "css",
            },
        },
    },
}
