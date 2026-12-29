-------------------------------------------
-- User Interface
-------------------------------------------

vim.opt.encoding = "UTF-8"
vim.g.have_nerd_font = true   -- enable icons
vim.opt.termguicolors = true   -- Needed for some terminals to display themes correctly
vim.opt.scrolloff = 5          -- minimium number of lines to keep above and below the cursor
vim.opt.showmatch = true       -- highlight matching brackets

-- Number column
vim.opt.number = true          -- enable Line Numbers
vim.opt.relativenumber = false -- line numbers relative to cursor position
vim.opt.signcolumn = 'auto'    -- enables column next to line numbers, used for diagnostics
vim.opt.cursorline = true      -- highlight line your cursor is on

-- To set settings for individual file types see "after/ftplugin/<FILETYPE>.lua"
vim.opt.breakindent = true     -- Allows lines to overflow
vim.opt.tabstop = 4            -- Tab Size - Vim default is 8, VSCode default is 4
vim.opt.shiftwidth = 4         -- Amount of whittespace for one level of indentation

-- Options for the display of whitespace characters. See `:help 'list'` and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '  ', trail = '·' }

-------------------------------------------
-- VIM Search Settings 
-------------------------------------------

vim.opt.ignorecase = true    -- Ignore case-sensitive search with /?
vim.opt.smartcase = true     -- If search includes a capital then make it case senstive
vim.opt.hlsearch = true      -- Highlight on search
vim.opt.incsearch = true     -- Start searching as you type, rather then waiting for submit
vim.opt.inccommand = 'split' -- preview :(s)ubstitute (search and replace) live in document

-- Clear search highlight when pressing escape
vim.keymap.set('n', '<ESC>', '<cmd>nohlsearch<CR>')

-------------------------------------------
-- Diagnostics
-------------------------------------------
require('language-tools.diagnostics')

-------------------------------------------
-- File History 
-------------------------------------------

vim.opt.undofile = true -- Save undo history when document / nvim is closed

-------------------------------------------
-- Clipboard 
-------------------------------------------
-- :checkhealth or :h clipboard to check if NVIM has clipboard access

vim.opt.clipboard = 'unnamedplus' -- Sets unnamed register (default) to use system clipboard ("+)

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

-- clipboard is reset each session
vim.opt.shada = "!,'50,<0,s10,h,r/tmp/,r/private/"
-- Explanation:
-- !     - save global variables (plugins may use this)
-- '50   - save marks for the last 50 files edited
-- <0		 - save 0 lines per register (reset registers each session)
-- s10   - skip items larger than 10KB (keeps startup fast)
-- h     - don't bring back search previous search highlight on startup
-- r/... - r/tmp & r/private are folders for temp files, forgot marks to those files
