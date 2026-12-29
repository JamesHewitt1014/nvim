-------------------------------------------
-- OPTIONS
-------------------------------------------

-- alias for setting options
local option = vim.opt

option.encoding = "UTF-8"

-------------------------------------------
-- User Interface
-------------------------------------------

vim.g.have_nerd_font = true   -- enable icons
option.termguicolors = true   -- Needed for some terminals to display themes correctly
option.scrolloff = 5          -- minimium number of lines to keep above and below the cursor
option.showmatch = true       -- highlight matching brackets

-- Number column
option.number = true          -- enable Line Numbers
option.relativenumber = false -- line numbers relative to cursor position
option.signcolumn = 'auto'    -- enables column next to line numbers, used for diagnostics
option.cursorline = true      -- highlight line your cursor is on

-- To set settings for individual file types see "after/ftplugin/<FILETYPE>.lua"
option.breakindent = true     -- Allows lines to overflow
option.tabstop = 4            -- Tab Size - Vim default is 8, VSCode default is 4
option.shiftwidth = 4         -- Amount of whittespace for one level of indentation

-- Options for the display of whitespace characters. See `:help 'list'` and `:help 'listchars'`
option.list = true
option.listchars = { tab = '  ', trail = '·' }

-------------------------------------------
-- VIM Search Settings 
-------------------------------------------

option.ignorecase = true    -- Ignore case-sensitive search with /?
option.smartcase = true     -- If search includes a capital then make it case senstive
option.hlsearch = true      -- Highlight on search
option.incsearch = true     -- Start searching as you type, rather then waiting for submit
option.inccommand = 'split' -- preview :(s)ubstitute (search and replace) live in document

-- Clear search highlight when pressing escape
vim.keymap.set('n', '<ESC>', '<cmd>nohlsearch<CR>')

-------------------------------------------
-- File History 
-------------------------------------------

vim.opt.undofile = true -- Save undo history when document / nvim is closed

-------------------------------------------
-- Clipboard 
-------------------------------------------
-- :checkhealth or :h clipboard to check if NVIM has clipboard access

option.clipboard = 'unnamedplus' -- Sets neovim to use system clipboard
vim.keymap.set('n', 'd', '"cd')   -- Copies into register a copy register instead of system board
vim.keymap.set('v', 'd', '"cd')
vim.keymap.set('n', 'c', '"cc')
vim.keymap.set('v', 'c', '"cc')
-- Change (d)elete and (c)change to not copy text (no longer cut)
--TODO: Do I want to try standard vim copypaste???

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- DIAGNOSTICS
require('language-tools.diagnostics')

