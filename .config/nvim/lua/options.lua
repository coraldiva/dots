-- ~/.config/nvim/lua/options.lua
--
----------------------------------------------------------------------
-- Options
----------------------------------------------------------------------
local o = vim.o
-- Show absolute line number on the cursor line
o.number = true
-- Show line numbers relative to the cursor position
o.relativenumber = true
-- Ignore case when searching
o.ignorecase = true
-- Override 'ignorecase' if the search pattern contains uppercase letters
o.smartcase = true
-- Highlight the screen line of the cursor
o.cursorline = true
-- Keep at least 10 lines visible above and below the cursor
o.scrolloff = 10
-- Show invisible characters such as tabs and trailing spaces
o.list = true
-- Enable 24-bit RGB colors in the terminal
o.termguicolors = true
-- Ask for confirmation instead of failing on unsaved changes
o.confirm = true
-- Number of spaces a tab character is displayed as
o.tabstop = 2
-- Number of spaces used for each step of (auto)indent
o.shiftwidth = 2
-- Number of spaces inserted when pressing Tab in insert mode
o.softtabstop = 2
-- Use spaces instead of tabs when indenting
o.expandtab = true
-- Copy the indentation of the previous line when starting a new line
o.smartindent = true
-- Copy the indentation of the previous line (base behavior for autoindent)
o.autoindent = true
-- Wrap long lines at word boundaries instead of mid-word
o.linebreak = true

----------------------------------------------------------------------
-- Filetypes
----------------------------------------------------------------------
vim.filetype.add({
  extension = {
    v = 'systemverilog',
    sv = 'systemverilog',
    vh = 'systemverilog',
    svh = 'systemverilog',
  },
})

----------------------------------------------------------------------
-- Keymaps
----------------------------------------------------------------------
local map = vim.keymap.set

-- Terminal / window navigation
map('t', '<Esc>', '<C-\\><C-n>')
map({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
map({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
map({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
map({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
map('n', '<A-h>', '<C-w>h')
map('n', '<A-j>', '<C-w>j')
map('n', '<A-k>', '<C-w>k')
map('n', '<A-l>', '<C-w>l')

-- Move by display lines
map('n', 'j', 'gj', { silent = true })
map('n', 'k', 'gk', { silent = true })

-- Fuzzy finder
map('n', '<leader>fb', function() require('fzf-lua').buffers() end, { desc = 'Buffers' })
map('n', '<leader>ff', function() require('fzf-lua').files() end, { desc = 'Find Files (Root Dir)' })
map('n', '<leader>fg', function() require('fzf-lua').live_grep() end, { desc = 'Find Files (git-files)' })
map('n', '<leader>fr', function() require('fzf-lua').oldfiles() end, { desc = 'Recent' })
map('n', '<leader>fn', '<cmd>enew<cr>', { desc = 'New File' })

----------------------------------------------------------------------
-- Autocmds & user commands
----------------------------------------------------------------------
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_user_command('GitBlameLine', function()
  local line = vim.fn.line('.')
  local file = vim.api.nvim_buf_get_name(0)
  print(vim.system({ 'git', 'blame', '-L', line .. ',+1', file }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })

vim.api.nvim_create_user_command('FixWeirdChars', function()
  local map_chars = {
    ['\xc2\xa0'] = ' ',
    ['\xe2\x80\x8b'] = '',
    ['\xe2\x80\xaf'] = ' ',
    ['\xe2\x81\xa0'] = '',
    ['\xe2\x80\x9c'] = '"',
    ['\xe2\x80\x9d'] = '"',
    ['\xe2\x80\x98'] = "'",
    ['\xe2\x80\x99'] = "'",
    ['\xe2\x88\x92'] = '-',
    ['\xef\xbc\x8c'] = ',',
  }
  local buf = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  for i, line in ipairs(lines) do
    for char, repl in pairs(map_chars) do
      line = line:gsub(char, repl)
    end
    lines[i] = line
  end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
end, {})
