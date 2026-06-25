require "nvchad.options"

local o = vim.o
local wo = vim.wo
local bo = vim.bo

-- line numbers
wo.number = true

-- large file highlighting (0 = no limit)
vim.treesitter.max_file_size = 0

-- tab defaults (4 spaces)
o.tabstop = 4
o.softtabstop = 4
o.shiftwidth = 4
o.expandtab = true

-- search
o.hlsearch = true
o.incsearch = true
o.ignorecase = true
o.smartcase = true

-- scrolling
o.scrolloff = 8
o.sidescrolloff = 8

-- performance
o.lazyredraw = true
o.updatetime = 300

-- split behavior
o.splitright = true
o.splitbelow = true
