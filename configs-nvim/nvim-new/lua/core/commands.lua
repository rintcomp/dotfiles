-- luacheck: globals vim
-- vim.api.nvim_create_user_command("Make", function(opts)
--   vim.cmd("cclose")
--
--   vim.cmd("make " .. opts.args)
--
--   vim.cmd("copen")
-- end, {
--   nargs = "*",
--   complete = "file",
--   desc = "Run make and open quickfix",
-- })
--
vim.api.nvim_create_user_command("Make", function(opts)
	local cmd = opts.args ~= "" and opts.args or "make"

	local output = vim.fn.systemlist(cmd)

	vim.fn.setqflist({}, " ", {
		title = "Build Output: " .. cmd,
		lines = output,
		efm = "%f:%l:%c: %m",
	})

	if #output > 0 then
		vim.cmd("botright copen 25")
	end
end, {
	nargs = "*",
	complete = "shellcmd",
	desc = "Run shell build command and push to quickfix",
})
