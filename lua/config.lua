
-- Line numbers
vim.o.number = true
vim.o.relativenumber = true   -- shows relative distance to other lines; great with counts like 5j

-- Indentation
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true        -- spaces instead of literal tabs
vim.o.breakindent = true      -- wrapped lines keep the indent of the original

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true        -- case-sensitive only if you type a capital letter

-- UI
vim.o.termguicolors = true    -- true color support (most terminals support this now)
vim.o.signcolumn = 'yes'      -- always reserve space for diagnostic/git signs, avoids text jumping
vim.o.scrolloff = 8           -- keep 8 lines of context above/below cursor
vim.o.cursorline = true       -- highlight the current line
vim.o.wrap = false            -- don't soft-wrap long lines

-- Behavior
vim.o.mouse = 'a'             -- enable mouse everywhere
vim.g.clipboard = 'osc52' -- yank/paste shares your OS clipboard
vim.o.clipboard = 'unnamedplus' -- yank/paste shares your OS clipboard
vim.o.undofile = true         -- persistent undo across sessions
vim.o.updatetime = 250        -- faster CursorHold events, swap-file writes
vim.o.splitright = true       -- vertical splits open to the right
vim.o.splitbelow = true       -- horizontal splits open below
