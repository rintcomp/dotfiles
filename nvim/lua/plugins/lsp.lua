local capabilities = require("cmp_nvim_lsp").default_capabilities()

local on_attach = function(_, bufnr)
	local opts = { noremap = true, silent = true, buffer = bufnr }
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
	vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
	vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
end

	vim.diagnostic.disable(bufnr)

	local builtin_nav = require("utils.builtin_nav")

	vim.keymap.set("n", "K", function()
		require("utils.hover_doc").show()
	end, opts)

	vim.keymap.set("n", "<leader>gd", builtin_nav.goto_definition, opts)
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
	vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
	vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
	vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
	vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
end

local servers = {
	c = { "clangd", { "clangd" } },
	cpp = { "clangd", { "clangd" } },
	go = { "gopls", { "gopls" } },
	rust = { "rust_analyzer", { "rust-analyzer" } },
	asm = { "asm_lsp", { "asm-lsp" } },
}

for ft, config in pairs(servers) do
	local name, cmd = unpack(config)
	vim.api.nvim_create_autocmd("FileType", {
		pattern = ft,
		callback = function()
			vim.lsp.start({
				name = name,
				cmd = cmd,
				root_dir = vim.fs.dirname(
					vim.fs.find({ ".git", "compile_commands.json", "go.mod", "Cargo.toml" }, { upward = true })[1]
				),
				capabilities = capabilities,
				on_attach = on_attach,
			})
		end,
	})
end

