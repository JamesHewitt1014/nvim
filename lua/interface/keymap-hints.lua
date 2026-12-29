local hints = require('mini.clue')

local function hint(mode, key, text)
	return { mode = mode, keys = key, desc = text }
end

local leader_clues = {
	hint({ 'n', 'x' }, '<leader>l', "󰅩 Language Tools"),
	hint('n', '<leader>w', "  Windows"),
}

local goto_clues = {
	hint('n', 'ga', "ASCII character details"),
	hint('n', 'gu', "Make text lowercase"),
	hint('n', 'gU', "Make text uppercase"),
	hint('n', 'gv', "Reselect last selection"),
	hint('n', 'gf', "Go to file under cursor"),
}

-- gx is a built-in mapping with its own (very long) description, which a normal hint can't override
hints.set_mapping_desc('n', 'gx', "Open URL or file (external)")

local window_clues = {
	hint('n', '<C-w>+', "Increase window height"),
	hint('n', '<C-w>-', "Decrease window height"),
	hint('n', '<C-w><', "Decrease window width"),
	hint('n', '<C-w>>', "Increase window width"),
	hint('n', '<C-w>=', "Equalize window sizes"),
	hint('n', '<C-w>x', "Swap windows"),
	hint('n', '<C-w>q', "Close window"),
	hint('n', '<C-w>z', "Close preview window"),
}

-- Registers to show, and what they are. Remove a line to hide a register, it will still work when typed.
local registers = {
	['+'] = " Clipboard",
	['0'] = " Last yank",
	['-'] = " Small delete",
	['.'] = " Last insert",
	[':'] = " Last command",
	['/'] = " Last search",
	['%'] = " Current file path",
	['#'] = " Previous file path",
}

-- Any other named register (a-z) shows up once something is stored in it
for letter in ('abcdefghijklmnopqrstuvwxyz'):gmatch('.') do
	registers[letter] = " Named"
end

-- Same for delete history, 1 is the most recent and 9 the oldest
for number = 1, 9 do
	registers[tostring(number)] = number == 1 and " Last delete" or ("  Delete history (%d)"):format(number)
end

-- Register contents squashed into a single short line
local function register_preview(register)
	local ok, text = pcall(vim.fn.getreg, register)
	if not ok then return '' end

	local max_length = 50
	text = vim.trim(vim.fn.strcharpart(text, 0, 1000))
	text = text:gsub('%s*\n%s*', ' ↵ '):gsub('%s+', ' ')
	text = vim.fn.strtrans(text)
	if vim.fn.strchars(text) > max_length then
		text = vim.fn.strcharpart(text, 0, max_length - 1) .. '…'
	end
	return text
end

-- Pad by display width rather than byte length so multi-byte icons stay aligned
local function pad_label(label, width)
	local pad = math.max(0, width - vim.fn.strdisplaywidth(label))
	return label .. string.rep(' ', pad)
end

-- This is a function so that mini.clue rebuilds the list every time, which lets us skip empty registers
local function register_clues()
	local clues = { hint('n', '"_', " Black hole (discard)") }
	for register, name in pairs(registers) do
		local preview = register_preview(register)
		if preview ~= '' then
			table.insert(clues, hint('n', '"' .. register, ('%s  %s'):format(pad_label(name, 22), preview)))
		end
	end
	return clues
end

hints.setup({
	triggers = {
		{ mode = 'n', keys = '<leader>' },
		{ mode = 'x', keys = '<leader>' },
		{ mode = 'n', keys = '<C-w>' }, -- window management
		{ mode = 'n', keys = 'g' },   -- goto
		{ mode = 'n', keys = '"' },   -- registers	
	},
	clues = {
		leader_clues,
		register_clues,
		window_clues,
		goto_clues,
	},
	window = {
		config = { width = 'auto' }, -- fit to content, default (30) cuts off register contents
	},
})
