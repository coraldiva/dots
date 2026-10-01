-- ~/.config/nvim/lua/whichkey.lua
--
--This file must be loaded after the plugins file.
--
local wk = require('which-key')
wk.setup({
  delay = 300,
  preset = 'helix',
  icons = {
    breadcrumb = '»',
    separator = '➜',
    group = '+',
    ellipsis = '…',
    mappings = true,
  },
  win = {
    border = 'rounded',
    padding = { 1, 2 },
    title = true,
    title_pos = 'center',
    no_overlap = false,
    wo = { winblend = 0 },
  },
  layout = {
    width = { min = 20, max = 50 },
    spacing = 3,
    align = 'left',
  },
  show_help = true,
  show_keys = true,
})

wk.add({
  { '<leader>f', group = 'file/find' },
  { '<leader>f b', desc = 'Buffers' },
  { '<leader>f c', desc = 'Find Config File' },
  { '<leader>f e', desc = 'Explorer NeoTree (Root Dir)' },
  { '<leader>f f', desc = 'Find Files (Root Dir)' },
  { '<leader>f g', desc = 'Find Files (git-files)' },
  { '<leader>f n', desc = 'New File' },
  { '<leader>f r', desc = 'Recent' },
  { '<leader>f t', desc = 'Terminal (Root Dir)' },
  { '<leader>l', group = 'LSP' },
  { '<leader>c', group = 'Code' },
  { '<leader>g', group = 'Git' },
  { '<leader>t', group = 'Toggle' },
  { '<leader>q', group = 'Quit' },
}, { prefix = '<leader>' })
