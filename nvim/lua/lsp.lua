-- Neovim 0.11 native LSP. Mason installs missing servers in Neovim's data dir.
local has_mason, mason = pcall(require, "mason")
if has_mason then
    mason.setup({
        PATH = "append",
    })
end

local has_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = has_cmp and cmp_lsp.default_capabilities()
    or vim.lsp.protocol.make_client_capabilities()

local servers = {
    -- Main languages
    "gopls", "clangd", "rust_analyzer", "pyright", "lua_ls",
    -- Frontend and Node.js
    "ts_ls", "eslint", "html", "cssls", "tailwindcss", "jsonls",
    "emmet_language_server",
    -- Common project files and scripts
    "yamlls", "bashls", "marksman", "taplo", "dockerls",
}

local server_settings = {
    gopls = {
        settings = { gopls = {
            analyses = { unusedparams = true, shadow = true },
            staticcheck = true,
            gofumpt = true,
        } },
    },
    clangd = { cmd = { "clangd", "--background-index", "--clang-tidy" } },
    rust_analyzer = {
        settings = { ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            check = { command = "clippy" },
        } },
    },
    pyright = {
        settings = { python = { analysis = {
            typeCheckingMode = "basic",
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
        } } },
    },
    lua_ls = {
        settings = { Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        } },
    },
    emmet_language_server = {
        root_dir = function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, { "package.json", ".git" }) or vim.fn.getcwd())
        end,
        init_options = {
            showAbbreviationSuggestions = true,
            showExpandedAbbreviation = "always",
            showSuggestionsAsSnippets = true,
        },
    },
}

for _, name in ipairs(servers) do
    vim.lsp.config(name, vim.tbl_deep_extend("force", {
        capabilities = capabilities,
    }, server_settings[name] or {}))
    vim.lsp.enable(name)
end

if has_mason then
    local has_bridge, bridge = pcall(require, "mason-lspconfig")
    if has_bridge then
	bridge.setup({
	    ensure_installed = {
		"pyright",
		"ts_ls",
		"eslint",
		"html",
		"cssls",
		"tailwindcss",
		"jsonls",
		"emmet_language_server",
		"yamlls",
		"bashls",
		"marksman",
		"taplo",
		"dockerls",
	    },
	    automatic_enable = false,
	})
    end
end

vim.diagnostic.config({
    virtual_text = { spacing = 2, source = "if_many" },
    severity_sort = true,
    float = { border = "rounded" },
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local opts = { buffer = event.buf, silent = true }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
    end,
})
