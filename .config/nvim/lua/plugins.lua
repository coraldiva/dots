-- ~/.config/nvim/lua/plugins.lua

-- Built-in package: automatically disable search highlighting
vim.cmd('packadd! nohlsearch')

vim.pack.add({
  -- Treesitter
  'https://github.com/nvim-treesitter/nvim-treesitter',
  -- LSP
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  -- markdown
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  'https://github.com/sammaji/markdown-preview.nvim',
  --fomat code
  'git@github.com:stevearc/conform.nvim.git',
  -- Fuzzy finder
  'https://github.com/ibhagwan/fzf-lua',
  -- Statusline and icons
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-lualine/lualine.nvim',
  -- Surround editing
  { src = 'https://github.com/kylechui/nvim-surround', version = vim.version.range('4.x') },
  -- Colorschemes
  { src = 'https://github.com/catppuccin/nvim',        name = 'catppuccin' },
  -- Color highlighter
  'https://github.com/catgoose/nvim-colorizer.lua',
  'https://github.com/folke/which-key.nvim',
})

----------------------------------------------------------------------
-- Plugin initialization
----------------------------------------------------------------------

vim.cmd.colorscheme "catppuccin-mocha"

require('mason').setup()
require('lualine').setup()

----------------------------------------------------------------------
-- render-markdown
----------------------------------------------------------------------
require('render-markdown').setup({
  preset = 'obsidian',
})

require('markdown-preview').setup({
  browser = { "firefox", "--new-window" }
})
----------------------------------------------------------------------
--  fzf-lua
----------------------------------------------------------------------
require('fzf-lua').setup({ fzf_colors = true })
-- Fuzzy finder
vim.keymap.set('n', '<leader>fb', function() require('fzf-lua').buffers() end, { desc = 'Buffers' })
vim.keymap.set('n', '<leader>ff', function() require('fzf-lua').files() end, { desc = 'Find Files (Root Dir)' })
vim.keymap.set('n', '<leader>fg', function() require('fzf-lua').live_grep() end, { desc = 'Live Grep (Project)' })
vim.keymap.set('n', '<leader>fG', function() require('fzf-lua').live_grep_glob() end, { desc = 'Live Grep with Glob' })
vim.keymap.set('n', '<leader>fr', function() require('fzf-lua').oldfiles() end, { desc = 'Recent' })
vim.keymap.set('n', '<leader>fn', '<cmd>enew<cr>', { desc = 'New File' })



----------------------------------------------------------------------
-- colorizer
----------------------------------------------------------------------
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
-- conform: format code
----------------------------------------------------------------------
require("conform").setup({
  formatters_by_ft = {
    c = { "clang_format" },
    python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
  },
  formatters = {
    clang_format = {
      prepend_args = { "--style=Google" },
    },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function(args)
    require("conform").format({ bufnr = args.buf })
  end,
})

--In Normal mode, press <leader>cf to format the current file.
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  require("conform").format({
    async = true, -- Enable asynchronous mode, without blocking the editor
    lsp_fallback = true,
  })
end, { desc = "Format buffer" })


----------------------------------------------------------------------
-- Treesitter
----------------------------------------------------------------------
require('nvim-treesitter').install({
  'c', 'make', 'lua', 'python',
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'c', 'make', 'lua', 'python', },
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
