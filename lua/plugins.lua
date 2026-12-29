-- Install plugins using Neovim's built-in vim.pack (v0.12+)
vim.pack.add {
  'https://github.com/echasnovski/mini.nvim',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  { src = 'https://github.com/ThePrimeagen/harpoon', version = 'harpoon2' },

  -- Language Tools
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/folke/lazydev.nvim',
  'https://github.com/mason-org/mason-lspconfig.nvim',
  'https://github.com/saghen/blink.cmp',
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
  'https://github.com/folke/sidekick.nvim',

  -- Themes
  'https://github.com/zaldih/themery.nvim',
}

-- User Interface setup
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

-- Language Tools setup
require 'language-tools.ls-manager'
require 'language-tools.autocomplete'
require 'language-tools.treesitter'
require 'language-tools.sidekick'

-- THEMES
require 'interface.themes'

