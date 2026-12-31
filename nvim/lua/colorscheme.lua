vim.opt.termguicolors = true
vim.opt.background = "dark"

require("gruber-darker").setup({
    bold = true,

    italic = {
        strings = false,
        comments = false,
        operators = false,
        folds = false,
    },

    invert = {
        signs = false,
        tabline = false,
        visual = false,
    },

    undercurl = true,
    underline = true,
})

vim.cmd.colorscheme("gruber-darker")
