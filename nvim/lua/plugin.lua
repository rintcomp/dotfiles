-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    local output = vim.fn.system({
        "git", "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        error("Failed to clone lazy.nvim:\n" .. output)
    end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- LSP
    "neovim/nvim-lspconfig",
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",

    -- Syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        build = ":TSUpdate",
    },

    -- Formatting
    "stevearc/conform.nvim",

    -- Fuzzy finder
    {
        "ibhagwan/fzf-lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
    },

    -- Colorscheme
    {
        "blazkowolf/gruber-darker.nvim",
        lazy = false,
        priority = 1000,
    },

    -- Autocomplete
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
    },

    -- Translation
    {
        "uga-rosa/translate.nvim",
        config = function()
            require("translate").setup({
                default = {
                    command = "google",
                    output = "floating",
                },
                preset = {
                    output = {
                        split = {
                            min_height = 10,
                        },
                    },
                },
            })
        end,
    },
}, {
    defaults = {
        lazy = false,
    },
    checker = {
        enabled = false,
    },
    change_detection = {
        notify = false,
    },
    rocks = {
        enabled = false,
    },
})
