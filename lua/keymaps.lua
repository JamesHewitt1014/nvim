--NOTE: 
--Some keybinds are part of their plugin config (i.e. autocomplete, file explorer, pickers)

-- alias for setting keybinds
local map = vim.keymap.set

----------------------------------
-- NAVIGATION
----------------------------------

map("n", "<tab>", FileExplorerToggle, { desc = "Open File Explorer" })
map("n", "<leader>s", GrepFiles, { desc = " Search (Grep)" })
map("n", "<leader>f", FindFile, { desc = " Open File" })
map("n", "<leader>h", SearchHelp, { desc = "󰘥 Nvim help" })

-- File Bookmarks
map('n', '<leader>m', MarkFile, { desc = " Bookmark File" })
map('n', '<leader><leader>', ListFileMarks, { desc = "Open Bookmarks List" })
map('n', 'g1', GotoMark1, { desc = "Goto Bookmark 1" })
map('n', 'g2', GotoMark2, { desc = "Goto Bookmark 2" })
map('n', 'g3', GotoMark3, { desc = "Goto Bookmark 3" })

-- Window Management
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
map('n', '<leader>wh', ':new<Enter>', { desc = 'New Horizontal Window' })
map('n', '<leader>wv', ':vertical:new<Enter>', { desc = 'New Vertical Window' })
map('n', '<leader>wn', ':bnext<Enter>', { desc = 'Move to next buffer' })
map('n', '<leader>wp', ':bprev<Enter>', { desc = 'Move to previous buffer' })

----------------------------------
-- TOOLS
----------------------------------

-- Note:
-- Autocomplete keybinds are under "language-tools/autocomplete"

-- Diagnostics
map('n', '<leader>le', vim.diagnostic.setloclist, { desc = ' Show All Errors' })
map('n', '<leader>e', OpenFloatingDiagnostic, { desc = ' Show Error' })

-- LSP Tools
map('n', 'K', vim.lsp.buf.hover, { desc = "Hover Documentation" })
map('n', '<leader>lr', vim.lsp.buf.rename, { desc = " Rename" })
map('n', '<leader>la', vim.lsp.buf.code_action, { desc = " List Code Actions" })
map('n', '<leader>lf', vim.lsp.buf.format, { desc = "󰉼 Format Code" })
map("n", "<leader>ls", ListSymbols, { desc = "󰊕 List Document Symbols" })
map('n', 'gd', vim.lsp.buf.definition, { desc = "Goto Definitions" })
map('n', 'gD', GoToDeclaration, { desc = "Goto Declaration" })
map('n', 'gr', GoToReferences, { desc = "Goto References" })
map('n', 'gI', GoToImplementation, { desc = "Goto Implementations" })
map('n', 'gT', GoToTypeDefinition, { desc = "Goto Type Definition" })

-- AI CLI
map('n', '<leader>a',
	function()
		require('sidekick.cli').toggle({
			filter = { installed = true }
		})
	end, { desc = '󱙺 Toggle AI CLI' })

map({ 'x' }, '<leader>a', function() require('sidekick.cli').send({ msg = '{this}' }) end, { desc = '󱙺 Send selection to AI' })
map({ 'n', 'x' }, '<leader>lp', function() require('sidekick.cli').prompt() end, { desc = '󰚩 Prompt' })

----------------------------------
-- MISC
----------------------------------

--- Theme Selector
map('n', '<leader>T', ':Themery<Enter>', { desc = " Change Theme" })

--- Clipboard
vim.keymap.set('n', 'd', '"dd')   -- Deletes go into register 'd' instead of system clipboard
vim.keymap.set('v', 'd', '"dd')   -- Deletes go into register 'd' instead of system clipboard
vim.keymap.set('n', 'c', '"cc')   -- Deletes go into register 'c' instead of system clipboard
vim.keymap.set('v', 'c', '"cc')   -- Deletes go into register 'c' instead of system clipboard

-- Enable ctrl-backspace in insert mode
map('i', '<C-BS>', '<C-w>') -- Ctrl-BS to delete a word (Ctrl-w in insert deletes a word)
map('i', '<C-H>', '<C-w>')  -- Some terminals map BS to Ctrl-H

-- Disable unused / undesirable keybinds
local unbind = vim.keymap.del
unbind('n', 'gO')
unbind('n', 'grr')
unbind('n', 'gra')
unbind('x', 'gra')
unbind('n', 'grn')
unbind('n', 'gri')
unbind('n', 'grt')
unbind('n', 'grx')

-- matchit loads after init.lua, so unbind g% on VimEnter
vim.api.nvim_create_autocmd('VimEnter', {
	callback = function()
		unbind('n', 'g%')
	end,
})

-- vim.keymap.del can't remove all default keybinds so use rebind <nop> instead
map('n', 's', '<nop>') -- s is just a worse version of c
map('n', 'S', '<nop>') -- S is just a worse version of cc
