-- ~/.config/nvim/init.lua

vim.g.mapleader = ' '

require('plugins')
require('options')
require('whichkey')
require('lsp')       -- 必须在 plugins 之后：覆盖默认配置并启用 LSP

