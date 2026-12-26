local lint = require("lint")

lint.linters.golangci_lint = {
	cmd = "golangci-lint",
	stdin = false,
	args = { "run", "--out-format=tab" },
	stream = "stdout",
	ignore_exitcode = true,
	parser = function(output)
		local diagnostics = {}
		for line in output:gmatch("[^\r\n]+") do
			-- golangci-lint у форматі tab: file:line:col: message
			local file, lnum, col, msg = line:match("^(.-):(%d+):(%d+):%s*(.*)$")
			if file then
				table.insert(diagnostics, {
					lnum = tonumber(lnum),
					col = tonumber(col),
					message = msg,
					severity = vim.lsp.protocol.DiagnosticSeverity.Warning,
				})
			end
		end
		return diagnostics
	end,
}

lint.linters_by_ft = {
	go = { "golangci_lint" },
}
