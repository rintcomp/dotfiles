local map = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.g.mapleader = " "

-- Normal mode
map("n", "<leader>w", ":w<CR>", opts)
map("n", "<leader>q", ":q<CR>", opts)

-- Insert mode
map("i", "jk", "<Esc>", opts)

-- Tabs
--vim.keymap.set("n", "<leader>n", ":tabnew<CR>", { silent = true })
--vim.keymap.set("n", "<leader>c", ":tabclose<CR>", { silent = true })
--vim.keymap.set("n", "<leader>l", ":tabnext<CR>", { silent = true })
--vim.keymap.set("n", "<leader>h", ":tabprev<CR>", { silent = true })

vim.keymap.set("n", "<leader>n", ":tabnew<CR>", { silent = true })
vim.keymap.set("n", "<leader>c", ":tabclose<CR>", { silent = true })
vim.keymap.set("n", "L", ":tabnext<CR>", { silent = true })
vim.keymap.set("n", "H", ":tabprev<CR>", { silent = true })

-- Explore
map("n", "<leader>e", "<Cmd>Explore<CR>", opts)

-- Plugin manager
map("n", "<leader>p", "<Cmd>Lazy<CR>", opts)

-- Fzf
local ok, fzf = pcall(require, "fzf-lua")
if ok then
	local actions = require("fzf-lua.actions")
	--map("n", "<leader>ff", fzf.files, opts)
	--map("n", "<leader>fg", fzf.live_grep, opts)
	map("n", "<leader>ff", function()
		fzf.files({
			actions = {
				["enter"] = require("fzf-lua.actions").file_tabedit
			}
		})
	end, opts)

	map("n", "<leader>fg", function()
		fzf.live_grep({
			actions = {
				["enter"] = function(selected, opts_fzf)
					-- Якщо вибрано хоча б один рядок
					if selected and #selected > 0 then
						-- Створюємо ОДНУ нову вкладку
						vim.cmd("tabnew")
						-- Відкриваємо у ній вибраний файл/рядок
						actions.file_edit(selected, opts_fzf)
					end
				end,
			},
		})
	end, opts)

map("n", "K", function()
		-- Перевіряємо наявність відкритого плаваючого вікна (hover window)
		local winids = vim.api.nvim_tabpage_list_wins(0)
		local has_float = false

		for _, winid in ipairs(winids) do
			if vim.api.nvim_win_get_config(winid).relative ~= "" then
				has_float = true
				break
			end
		end

		if has_float then
			-- ДРУГЕ натискання K:
			-- 1. Повертаємо фокус і закриваємо hover-вікно
			vim.cmd("wincmd p")
			vim.cmd("pclose")

			-- 2. Створюємо нову вкладку
			vim.cmd("tab split")

			-- 3. Викликаємо lsp_definitions з використанням актуального параметра jump1
			fzf.lsp_definitions({
				jump1 = true, -- Актуальний аналог jump_to_single_result
				actions = {
					["enter"] = function(selected, opts_fzf)
						if selected and #selected > 0 then
							actions.file_edit(selected, opts_fzf)
						end
					end,
				},
			})
		else
			-- ПЕРШЕ натискання K: показуємо компактне плаваюче вікно hover
			vim.lsp.buf.hover()
		end
	end, opts)
end

map("n", "<leader>r", function()
  for name,_ in pairs(package.loaded) do
    if name:match("^config") or name:match("^keymaps") then
      package.loaded[name] = nil
    end
  end
  dofile(vim.env.MYVIMRC)
  print("Lua config reloaded")
end, opts)

map("v", "<leader>t", "<Cmd>Translate uk -source=en<CR>", opts)


