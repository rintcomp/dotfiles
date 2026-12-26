local opts = vim.opt

opts.guicursor = "i:block"
opts.nu = true
opts.tabstop = 4
opts.softtabstop = 4
opts.shiftwidth = 4
opts.expandtab = true
opts.smartindent = true
opts.breakindent = true
opts.ignorecase = true
opts.smartcase = true
opts.signcolumn = "yes"
opts.updatetime = 250
opts.listchars = "tab: >,multispace:|    ,eol:<"
opts.winborder = "rounded"
opts.clipboard = "unnamedplus"

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "html", "css", "scss", "json", "jsonc", "yaml", "markdown" },
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "go", "gomod", "gowork", "make" },
    callback = function()
        vim.opt_local.expandtab = false
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
    end,
})

