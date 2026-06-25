require("nvchad.configs.lspconfig").defaults()

-- Go
vim.lsp.config("gopls", {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        shadow = true,
        nilness = true,
        unusedwrite = true,
      },
      staticcheck = true,
      gofumpt = true,
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
})

-- Docker
vim.lsp.config("dockerls", {})
vim.lsp.config("docker_compose_language_service", {})
vim.lsp.config("yamlls", {
  settings = {
    yaml = {
      schemas = {
        ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema.json"] = "docker-compose*.{yml,yaml}",
        ["https://raw.githubusercontent.com/OAI/OpenAPI-Specification/main/schemas/v3.0/schema.json"] = "openapi*.{yml,yaml}",
      },
    },
  },
})

-- General
vim.lsp.config("bashls", {})
vim.lsp.config("html", {})
vim.lsp.config("cssls", {})

-- Enable all
vim.lsp.enable({
  "gopls",
  "dockerls",
  "docker_compose_language_service",
  "yamlls",
  "bashls",
  "html",
  "cssls",
})
