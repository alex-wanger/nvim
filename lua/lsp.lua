require('blink.cmp').setup({
  keymap = { preset = 'super-tab' },     -- <C-y> accept, <C-n>/<C-p> or Up/Down to navigate
  sources = { default = { 'lsp', 'path', 'buffer' } },
})

vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index' },
  filetypes = { 'c', 'cpp' },
  root_markers = { 'compile_commands.json', 'compile_flags.txt', '.clangd', '.git' },
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

vim.lsp.enable('clangd')
