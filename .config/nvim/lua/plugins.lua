-- ~/.config/nvim/lua/plugins.lua

-- Built-in package: automatically disable search highlighting
vim.cmd('packadd! nohlsearch')

vim.pack.add({
  -- Treesitter
  'https://github.com/nvim-treesitter/nvim-treesitter',
  -- LSP
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  -- Fuzzy finder
  'https://github.com/ibhagwan/fzf-lua',
  -- Statusline and icons
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-lualine/lualine.nvim',
  -- Surround editing
  { src = 'https://github.com/kylechui/nvim-surround', version = vim.version.range('4.x') },
  -- Colorschemes
  { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
  'https://github.com/rebelot/kanagawa.nvim',
  -- Color highlighter
  'https://github.com/catgoose/nvim-colorizer.lua',
  'https://github.com/folke/which-key.nvim',
})

----------------------------------------------------------------------
-- Plugin initialization
----------------------------------------------------------------------

vim.cmd('colorscheme kanagawa')
-- vim.cmd.colorscheme "catppuccin-macchiato"

require('fzf-lua').setup({ fzf_colors = true })
require('mason').setup()
require('lualine').setup({
  -- options = { theme = 'horizon' },
})

require('colorizer').setup({
  filetypes = { '*' },
  options = {
    parsers = {
      css_fn = true,
      names = { enable = false },
    },
    display = {
      mode = 'virtualtext',
      virtualtext = { position = 'after' },
    },
  },
})
----------------------------------------------------------------------
-- Treesitter
----------------------------------------------------------------------
require('nvim-treesitter').install({
  'qmljs', 'c', 'rust', 'lua', 'systemverilog', 'bash', 'zsh', 'make',
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'qml', 'lua', 'vim', 'rust', 'c', 'systemverilog', 'make', 'sh', 'zsh' },
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Update Treesitter parsers after install/update
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    if ev.data.spec.name == 'nvim-treesitter'
      and (ev.data.kind == 'install' or ev.data.kind == 'update') then
      local ok, err = pcall(vim.cmd, 'TSUpdate')
      if not ok then
        vim.notify('TSUpdate failed: ' .. err, vim.log.levels.WARN)
      end
    end
  end,
})

----------------------------------------------------------------------
-- Remove inactive plugins
----------------------------------------------------------------------
vim.pack.del(
  vim.iter(vim.pack.get())
    :filter(function(x) return not x.active end)
    :map(function(x) return x.spec.name end)
    :totable()
)
