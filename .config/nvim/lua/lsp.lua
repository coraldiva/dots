-- ~/.config/nvim/lua/lsp.lua
--This file must be loaded after the plugins.lua file.
-- lsp config
-- clangd
vim.lsp.config('clangd', {
  cmd = {
    'clangd',
    '--background-index',
    '--clang-tidy',
    '--header-insertion=iwyu',
    '--completion-style=detailed',
    '--function-arg-placeholders',
    '--fallback-style=llvm',
  },
  filetypes = { 'c', 'cpp' },
  root_markers = { '.clangd', 'compile_commands.json', '.git' },
})

-- lua_ls
vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },

  on_init = function(client)
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if
        path ~= vim.fn.stdpath('config')
        and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
      then
        return
      end
    end

    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = {
        version = 'LuaJIT',
        path = {
          'lua/?.lua',
          'lua/?/init.lua',
        },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          '${3rd}/luv/library',
          '${3rd}/busted/library',
          '${3rd}/luassert/library',
        },
      },
    })
  end,

  settings = {
    Lua = {},
  },
})

-- qmlls
vim.lsp.config('qmlls', {
  cmd = { 'qmlls6' },
  filetypes = { 'qml' },
  root_markers = { '.git' },
})

-- verible
vim.lsp.config('verible', {
  cmd = {
    'verible-verilog-ls',
    '--rules_config_search',
    '--indentation_spaces=4',
  },
  filetypes = { 'verilog', 'systemverilog' },
  root_markers = {
    '.git',
    'verible.filelist',
    '.verible_lint_rules',
    'verible.rules',
    '.rules.verible_lint',
    '.svls.toml',
  },
  single_file_support = true,
})

--bash-language-server
-- vim.lsp.config('bashls', {
--   cmd = { 'bash-language-server', 'start' },
--   filetypes = { 'sh', 'zsh' },
--   root_markers = { '.git' },
-- })
--

-- Enable
vim.lsp.enable({
  'clangd',
  'lua_ls',
  'qmlls',
  'verible',
})

-- LSP keymaps
local map = vim.keymap.set
map('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code Action' })
map('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'Rename' })
