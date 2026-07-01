require "nvchad.autocmds"

local augroup = vim.api.nvim_create_augroup("user_settings", { clear = true })

-- Go: real tabs
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = "go",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.softtabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.expandtab = false
  end,
})

-- Makefile: real tabs
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = "make",
  callback = function()
    vim.bo.expandtab = false
  end,
})

-- YAML: 2-space indent
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.bo.shiftwidth = 2
  end,
})

-- JSON: 2-space indent
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = "json",
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.bo.shiftwidth = 2
  end,
})
