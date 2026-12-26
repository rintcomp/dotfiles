local M = {}

M.show = function()
	local params = vim.lsp.util.make_position_params()
	local clients = vim.lsp.get_active_clients()

	if #clients == 0 then
		-- fallback на man для системних функцій
		local word = vim.fn.expand("<cword>")
		vim.cmd("split | terminal man " .. word)
		return
	end

	vim.lsp.buf_request(0, "textDocument/hover", params, function(err, result, ctx)
		if err or not result or not result.contents then
			return
		end

		local lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
		lines = vim.lsp.util.trim_empty_lines(lines)
		if vim.tbl_isempty(lines) then
			return
		end

		-- конкатенуємо в текст, прибираємо markdown backticks
		local text = table.concat(lines, "\n"):gsub("`", "")

		-- Перевіряємо, чи є уже відкритий hover buffer
		local hover_buf = vim.g.hover_buf or nil
		if not hover_buf or not vim.api.nvim_buf_is_valid(hover_buf) then
			hover_buf = vim.api.nvim_create_buf(false, true) -- scratch buffer
			vim.g.hover_buf = hover_buf
		end

		-- Встановлюємо горизонтальний split або reuse існуючий
		local hover_win = nil
		for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
			if vim.api.nvim_win_get_buf(w) == hover_buf then
				hover_win = w
				break
			end
		end

		if not hover_win then
			vim.cmd("split")
			hover_win = vim.api.nvim_get_current_win()
			vim.api.nvim_win_set_buf(hover_win, hover_buf)
		end

		vim.api.nvim_buf_set_lines(hover_buf, 0, -1, false, vim.split(text, "\n"))
		vim.api.nvim_buf_set_option(hover_buf, "filetype", "c")
		vim.api.nvim_buf_set_option(hover_buf, "bufhidden", "wipe")
		vim.api.nvim_buf_set_option(hover_buf, "modifiable", false)
		vim.api.nvim_buf_set_option(hover_buf, "wrap", true)

		-- повертаємо курсор у код
		vim.api.nvim_set_current_win(vim.fn.win_getid(vim.fn.winnr("#")))
	end)
end

return M
