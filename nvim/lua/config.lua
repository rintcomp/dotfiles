local opts = vim.opt

-- Appearance
opts.termguicolors = true
opts.background = "dark"
opts.guicursor = "n-v-c-i:block"
opts.number = true
opts.relativenumber = false
opts.cursorline = true
opts.signcolumn = "yes"
opts.colorcolumn = ""
opts.winborder = "rounded"

-- Interface
opts.showmode = false
opts.showcmd = false
opts.laststatus = 2
opts.showtabline = 1
opts.ruler = true

-- Indentation
opts.tabstop = 4
opts.softtabstop = 4
opts.shiftwidth = 4
opts.expandtab = true
opts.smartindent = true
opts.breakindent = true

-- Search
opts.ignorecase = true
opts.smartcase = true

-- Editor behavior
opts.updatetime = 250
opts.listchars = "tab: >,multispace:|    ,eol:<"
opts.clipboard = "unnamedplus"

-- Filetype-specific indentation
local indentation = vim.api.nvim_create_augroup(
    "FiletypeIndentation",
    { clear = true }
)

-- Web development and configuration files
vim.api.nvim_create_autocmd("FileType", {
    group = indentation,
    pattern = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "html",
        "css",
        "scss",
        "json",
        "jsonc",
        "yaml",
        "markdown",
    },
    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
    end,
})

-- Go and Makefiles
vim.api.nvim_create_autocmd("FileType", {
    group = indentation,
    pattern = {
        "go",
        "gomod",
        "gowork",
        "make",
    },
    callback = function()
        vim.opt_local.expandtab = false
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 0
    end,
})
