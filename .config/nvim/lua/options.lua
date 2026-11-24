-- ~/.config/nvim/lua/options.lua

----------------------------------------------------------------------
-- Options
----------------------------------------------------------------------
-- Show absolute line number on the cursor line
vim.o.number = true
-- Show line numbers relative to the cursor position
vim.o.relativenumber = true
-- Ignore case when searching
vim.o.ignorecase = true
-- Override 'ignorecase' if the search pattern contains uppercase letters
vim.o.smartcase = true
-- Highlight the screen line of the cursor
vim.o.cursorline = true
-- Keep at least 10 lines visible above and below the cursor
vim.o.scrolloff = 10
-- Show invisible characters such as tabs and trailing spaces
vim.o.list = true
-- Enable 24-bit RGB colors in the terminal
vim.o.termguicolors = true
-- Ask for confirmation instead of failing on unsaved changes
vim.o.confirm = true
-- Number of spaces a tab character is displayed as
vim.o.tabstop = 2
-- Number of spaces used for each step of (auto)indent
vim.o.shiftwidth = 2
-- Number of spaces inserted when pressing Tab in insert mode
vim.o.softtabstop = 2
-- Use spaces instead of tabs when indenting
vim.o.expandtab = true
-- Copy the indentation of the previous line when starting a new line
vim.o.smartindent = true
-- Copy the indentation of the previous line (base behavior for autoindent)
vim.o.autoindent = true
-- Wrap long lines at word boundaries instead of mid-word
vim.o.linebreak = true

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
-- Normal mode: <leader>w to save
-- vim.keymap.set('n', '<C-s>', ':w<CR>', { desc = "Save file" })
vim.keymap.set('n', '<leader>w', ':w<CR>', { desc = "Save file" })
-- Insert mode: <leader>w to save (exit insert, save, return to insert)
-- The <Space> are mapped in the insert mode, which causes a delay when <space> are input.
-- vim.keymap.set('i', '<leader>w', '<Esc>:w<CR>a', { desc = 'Save file from insert mode' })
-- vim.keymap.set('i', '<C-s>', '<Esc>:w<CR>a', { desc = "Save file from insert mode" })

-- Terminal / window navigation
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set('n', '<A-h>', '<C-w>h')
vim.keymap.set('n', '<A-j>', '<C-w>j')
vim.keymap.set('n', '<A-k>', '<C-w>k')
vim.keymap.set('n', '<A-l>', '<C-w>l')
-- enter insert mode automatically after opening terminal
vim.keymap.set('n', '<leader>th', function()
  vim.cmd('split | terminal')
  vim.cmd('startinsert')
end, { desc = 'Horizontal terminal' })
-- enter insert mode automatically after opening terminal
vim.keymap.set('n', '<leader>tv', function()
  vim.cmd('vsplit | terminal')
  vim.cmd('startinsert')
end, { desc = 'Vertical terminal' })
-- Move by display lines
-- vim.keymap.set('n', 'j', 'gj', { silent = true })
-- vim.keymap.set('n', 'k', 'gk', { silent = true })

-- Copy to system clipboard (Normal mode: copy current line)
vim.keymap.set({ 'n' }, '<leader>y', '"+yy', { desc = 'Yank to system clipboard' })
-- Copy to system clipboard (Visual mode: copy selection)
vim.keymap.set({ 'v' }, '<leader>y', '"+y', { desc = 'Yank selection to system clipboard' })
-- Paste from system clipboard (Normal mode)
vim.keymap.set({ 'n' }, '<leader>p', '"+p', { desc = 'Paste from system clipboard' })
-- Paste from system clipboard (Visual mode, replaces selection)
vim.keymap.set({ 'v' }, '<leader>p', '"+p', { desc = 'Paste from system clipboard' })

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
