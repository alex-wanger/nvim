vim.pack.add({
  { src = 'https://github.com/saghen/blink.cmp', version = 'v1.10.0' },
  { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' },
  { src = 'https://github.com/windwp/nvim-autopairs' }
})

require('nvim-autopairs').setup()
