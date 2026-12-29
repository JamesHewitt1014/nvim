
local later = MiniDeps.later
local treesitter = require('nvim-treesitter')

treesitter.setup {
	--Directory to install parsers and queries
	install_dir = vim.fn.stdpath('data') .. '/site',
}

-- Install missing treesitter parsers on startup, will ignore if already installed
treesitter.install({ 'lua', 'rust', 'go' })

-- Enable highlighting in filetypes
vim.api.nvim_create_autocmd('FileType', {
	pattern = { 'rs', 'lua', 'go'}, -- Add file names here (i.e. rs, lua, go, etc)
	callback = function() vim.treesitter.start() end,
})
