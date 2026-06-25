require "nvchad.mappings"

local map = vim.keymap.set

-- command mode
map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- split navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to below split" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to above split" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right split" })

-- split resize
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- LSP
map("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "gr", vim.lsp.buf.references, { desc = "Show references" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>cf", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })

-- diagnostics
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "<leader>dl", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- Git
map("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Git status" })
map("n", "<leader>gb", "<cmd>Git blame<CR>", { desc = "Git blame" })
map("n", "<leader>gd", "<cmd>Gdiffsplit<CR>", { desc = "Git diff" })
map("n", "<leader>gl", "<cmd>Git log<CR>", { desc = "Git log" })
map("n", "<leader>gp", "<cmd>Git push<CR>", { desc = "Git push" })

-- Makefile
map("n", "<leader>mm", "<cmd>make<CR>", { desc = "Run make" })
map("n", "<leader>mc", "<cmd>make clean<CR>", { desc = "Run make clean" })
map("n", "<leader>mt", "<cmd>make test<CR>", { desc = "Run make test" })

-- Docker
map("n", "<leader>dcu", ":term docker compose up -d<CR>", { desc = "Docker compose up" })
map("n", "<leader>dcd", ":term docker compose down<CR>", { desc = "Docker compose down" })
map("n", "<leader>dcb", ":term docker compose build<CR>", { desc = "Docker compose build" })
map("n", "<leader>dcl", ":term docker compose logs -f<CR>", { desc = "Docker compose logs" })

-- buffer management
map("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Close buffer" })
map("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>bp", "<cmd>bprev<CR>", { desc = "Previous buffer" })
