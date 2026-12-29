local hints = require('mini.clue')

local function hint(mode, key, text)
	return { mode = mode, keys = key, desc = text}
end

local goto_clues = {
	hint('n', 'ga', "ASCII character details"),
	hint('n', 'gu', "Make text lowercase"),
	hint('n', 'gU', "Make text uppercase"),
	hint('n', 'gv', "Reselect last selection"),
	hint('n', 'gf', "Go to file under cursor"),
	hint('n', 'gx', "Open URL or file (external)"),
}

local goto_windows = {
	hint('n', '<C-w>+', "Increase window height"),
	hint('n', '<C-w>-', "Decrease window height"),
	hint('n', '<C-w><', "Decrease window width"),
	hint('n', '<C-w>>', "Increase window width"),
	hint('n', '<C-w>=', "Equalize window sizes"),
	hint('n', '<C-w>x', "Swap current with next window"),
	hint('n', '<C-w>q', "Close window"),
	hint('n', '<C-w>z', "Close preview window"),
}

hints.setup({
	triggers = {
		{ mode = 'n', keys = '<leader>' },
		{ mode = 'x', keys = '<leader>' },
		{ mode = 'n', keys = 'g' }, --goto
		{ mode = 'n', keys = '"' }, --registers	
		{ mode = 'n', keys = '<C-w>'},
		-- { mode = 'n', keys = "'" }, --marks
	},
	clues = {
		hints.gen_clues.registers({
			show_contents = true
		}),
		hint({'n', 'x'}, '<leader>l', "󰅩 Language Tools"),
		hint('n', '<leader>w', "  Windows"),
		goto_windows,
		goto_clues,
		-- hints.gen_clues.marks(),
		--hint('n', '<leader>d', " Debug"),
	}
})
