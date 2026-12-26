local ok, conform = pcall(require, "conform")
if not ok then return end

conform.setup({
    formatters_by_ft = {
        go = { "goimports", "gofmt", stop_after_first = true },
        c = { "clang_format" }, cpp = { "clang_format" },
        rust = { "rustfmt" },
        python = { "ruff_format" },
        lua = { "stylua" },
        javascript = { "prettier" }, javascriptreact = { "prettier" },
        typescript = { "prettier" }, typescriptreact = { "prettier" },
        html = { "prettier" }, css = { "prettier" }, scss = { "prettier" },
        json = { "prettier" }, jsonc = { "prettier" },
        yaml = { "prettier" }, markdown = { "prettier" },
    },
    default_format_opts = { lsp_format = "fallback" },
    format_on_save = { timeout_ms = 1500, lsp_format = "fallback" },
})

vim.keymap.set({ "n", "v" }, "<leader>fm", function()
    conform.format({ async = true, lsp_format = "fallback" })
end, { desc = "Format code" })
