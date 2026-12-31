vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core configuration
require("config")
require("font")

-- Plugin management
require("plugin")

-- Development environment
require("cmp_config")
require("lsp")
require("treesitter")
require("format")

-- Editor functionality
require("fzf")
require("autocmd")
require("keymaps")
require("colorscheme")

