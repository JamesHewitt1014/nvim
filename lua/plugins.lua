-- Install plugins using Neovim's built-in vim.pack (v0.12+)
vim.pack.add {
	-- Interface
  'https://github.com/echasnovski/mini.nvim',
  'https://github.com/nvim-lualine/lualine.nvim',

  -- Tools
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/folke/lazydev.nvim',
  'https://github.com/mason-org/mason-lspconfig.nvim',
  'https://github.com/saghen/blink.cmp',
  'https://github.com/folke/sidekick.nvim',

  -- Themes
  'https://github.com/zaldih/themery.nvim',
}

-- Interface setup
require 'interface.icons'
require 'interface.animations'
require 'interface.file-explorer'
require 'interface.highlight'
require 'interface.picker'
require 'interface.startscreen'
require 'interface.keymap-hints'
require 'interface.statusline'
require 'interface.bookmarks'
require('mini.jump').setup()

-- Tools setup
require 'language-tools.ls-manager'
require 'language-tools.autocomplete'
require 'language-tools.sidekick'

-- Themes (call last)
require 'interface.themes'

