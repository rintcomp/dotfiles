local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({
      "git", "clone", "--depth", "1",
      "https://github.com/wbthomason/packer.nvim",
      install_path,
    })
    vim.cmd("packadd packer.nvim")
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

return require("packer").startup(function(use)
  use "wbthomason/packer.nvim"

  -- Сучасний стек LSP
  use "neovim/nvim-lspconfig"
  use { "mason-org/mason.nvim" }
  use { "mason-org/mason-lspconfig.nvim" }
  use { "nvim-treesitter/nvim-treesitter", branch = "master", run = ":TSUpdate" }
  use "stevearc/conform.nvim"

  use { "ibhagwan/fzf-lua", requires = { "nvim-tree/nvim-web-devicons" }}
  -- use "blazkowolf/gruber-darker.nvim"
  use { "ellisonleao/gruvbox.nvim" }

  -- Autocomplete стек
  use { "hrsh7th/nvim-cmp", requires = {
      "hrsh7th/cmp-nvim-lsp", 
      "hrsh7th/cmp-buffer",  
      "hrsh7th/cmp-path",   
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip"
  }}

  use {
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
    end
  }

  if packer_bootstrap then
    require("packer").sync()
  end
end)
