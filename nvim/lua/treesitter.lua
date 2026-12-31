local ok, treesitter = pcall(require, "nvim-treesitter.configs")
if not ok then return end

treesitter.setup({
    ensure_installed = {
        "bash", "c", "cpp", "css", "dockerfile", "go", "gomod", "gosum", "gowork",
        "html", "javascript", "json", "jsonc", "lua", "markdown", "markdown_inline",
        "python", "regex", "rust", "scss", "sql", "toml", "tsx", "typescript",
        "vim", "vimdoc", "yaml",
    },
    auto_install = true,
    highlight = { enable = true },
    indent = { enable = true, disable = { "python", "yaml" } },
})
