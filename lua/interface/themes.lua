vim.pack.add {
  'https://github.com/bluz71/vim-moonfly-colors',
  'https://github.com/catppuccin/nvim',
  'https://github.com/rebelot/kanagawa.nvim',
  'https://github.com/EdenEast/nightfox.nvim',
  'https://github.com/folke/tokyonight.nvim',
  'https://github.com/xero/miasma.nvim',
  'https://github.com/ribru17/bamboo.nvim',
  'https://github.com/sainnhe/gruvbox-material',
}

require("themery").setup({
	themes = {
		{
			name = "gruvbox",
			colorscheme = "gruvbox-material"
		},
		{
			name = "tokyonight",
			colorscheme = "tokyonight"
		},
		{
			name = "bamboo",
			colorscheme = "bamboo"
		},
		{
			name = "miasma",
			colorscheme = "miasma"
		},
		{
			name = "carbonfox",
			colorscheme = "carbonfox"
		},
		{
			name = "duskfox",
			colorscheme = "duskfox"
		},
		{
			name = "nordfox",
			colorscheme = "nordfox"
		},
		{
			name = "catppuccin",
			colorscheme = "catppuccin-macchiato"
		},
		{
			name = "moonfly",
			colorscheme = "moonfly"
		},
		{
			name = "kanagawa dragon",
			colorscheme = "kanagawa-dragon"
		},
		{
			name = "kanagawa wave",
			colorscheme = "kanagawa-wave"
		},
	},
	makePersistent = true
})

require("themery")


