local servers = {
  asm = "lsp.asm",
  clangd = "lsp.clangd",
  gopls = "lsp.gopls",
  lua_ls = "lsp.lua_ls",
  pyright = "lsp.pyright",
  rust_analyzer = "lsp.rust_analyzer",
}

for _, module in pairs(servers) do
  local cfg = require(module)
  vim.lsp.start(cfg)
end
