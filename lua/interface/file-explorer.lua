local MiniFiles = require("mini.files")
MiniFiles.setup({
	mappings = {
		reset = "<Space>",
		show_help = "?",
	}
})

FileExplorerToggle = function()
	if not MiniFiles.close() then MiniFiles.open() end
end

