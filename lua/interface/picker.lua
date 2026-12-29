local MiniPick = require('mini.pick')
local MiniExtra = require('mini.extra')

MiniExtra.setup()

MiniPick.setup({
	mappings = {
		choose_in_vsplit = '<C-s>', -- Vertical split
		paste = '<C-p>',
		scroll_down = '<C-j>',
		scroll_up = '<C-k>',
		scroll_left = '<C-h>',
		scroll_right = '<C-l>',
		refine = '<C-Space>',
		delete_left = '<C-BS>',

		-- Disable these bindings
		choose_in_split = '', -- Horizontal split
		choose_in_tabpage = '',
		choose_marked = '',
		refine_marked = '',
		mark = '',
		mark_all = '',
	}
})

-- SEARCH TOOLS
DefaultFileTool = {tool='git'} --Default tool, can do everything
FileFinderTool = {tool='fd'}   --Optimal tool for file search, must be installed on system
FileGrepTool = {tool='rg'}     --Optimal tool for live grep, must be installed on system

-----------
-- PICKERS
-----------

-- Replace standard vim ui select with mini.pick
vim.ui.select = MiniPick.ui_select

FindFile = function() MiniPick.builtin.files(DefaultFileTool) end

GrepFiles = function() MiniPick.builtin.grep_live(DefaultFileTool) end

SearchHelp = function() MiniPick.builtin.help() end

RecentFiles = function() MiniExtra.pickers.oldfiles() end

ListBuffers = function() MiniPick.builtin.buffers() end

GoToDefinition = function()
	MiniExtra.pickers.lsp({scope='definition'})
end

GoToDeclaration = function()
	MiniExtra.pickers.lsp({scope='declaration'})
end

GoToImplementation = function()
	MiniExtra.pickers.lsp({scope='implementation'})
end

GoToTypeDefinition = function()
	MiniExtra.pickers.lsp({scope='type_definition'})
end

GoToReferences = function()
	MiniExtra.pickers.lsp({scope='references'})
end

ListSymbols = function()
	MiniExtra.pickers.lsp({scope='document_symbol'})
end

-- Example Custom Picker
-- function My_custom_picker()
--   vim.ui.select({ "Option 1", "Option 2", "Option 3" }, {
--     prompt = "Choose an option:",
--   }, function(choice)
--     print("You picked: " .. (choice or "nothing"))
--   end)
-- end
