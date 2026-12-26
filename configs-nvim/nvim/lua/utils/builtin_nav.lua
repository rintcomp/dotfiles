local M = {}

function M.goto_definition()
	local params = vim.lsp.util.make_position_params()
	vim.lsp.buf_request(0, "textDocument/definition", params, function(err, result)
		if err or not result or vim.tbl_isempty(result) then
			return
		end

		local def = result[1]
		if def.uri then
			local fname = vim.uri_to_fname(def.uri)
			vim.cmd("tabedit " .. fname)
			vim.api.nvim_win_set_cursor(0, { def.range.start.line + 1, def.range.start.character })
		end
	end)
end

return M
