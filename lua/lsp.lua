-- Shared defaults for every server (capabilities from blink.cmp)
vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

-- Server-specific overrides (nvim-lspconfig supplies the rest)
vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index' },
})

-- Buffer-local keymaps when an LSP attaches
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
  callback = function(args)
    local buf = args.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    map('n', 'gd', vim.lsp.buf.definition, 'Goto Definition')
    map('n', 'gD', vim.lsp.buf.declaration, 'Goto Declaration')
    map('n', 'gr', vim.lsp.buf.references, 'References')
    map('n', 'gi', vim.lsp.buf.implementation, 'Goto Implementation')
    map('n', 'K', vim.lsp.buf.hover, 'Hover')
    map('n', '<leader>rn', vim.lsp.buf.rename, 'Rename')
    map('n', '<leader>ca', vim.lsp.buf.code_action, 'Code Action')
    map('n', '<leader>d', vim.diagnostic.open_float, 'Line Diagnostics')
    map('n', '[d', function()
      vim.diagnostic.jump({ count = -1 })
    end, 'Prev Diagnostic')
    map('n', ']d', function()
      vim.diagnostic.jump({ count = 1 })
    end, 'Next Diagnostic')
  end,
})
