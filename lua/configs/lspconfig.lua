local M = {}

function M.setup()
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
    filetypes = { "yaml", "yaml.gitlab", "yaml.helm-values" },
    settings = {
      yaml = {
        schemaStore = {
          enable = false,
        },
        schemas = {
          ["https://json.schemastore.org/openapi-3.0.json"] = "openapi*.{yml,yaml}",
        },
      },
    },
  })

  -- General
  vim.lsp.config("bashls", {})
  vim.lsp.config("html", {})
  vim.lsp.config("cssls", {})
  vim.lsp.config("jsonls", {})
  vim.lsp.config("intelephense", {
    handlers = {
      ["textDocument/publishDiagnostics"] = function() end,
    },
    init_options = {
      storagePath = vim.fn.stdpath("cache") .. "/intelephense",
    },
    settings = {
      intelephense = {
        diagnostics = {
          enable = false,
        },
        telemetry = {
          enabled = false,
        },
      },
    },
  })

  vim.lsp.enable({
    "gopls",
    "dockerls",
    "docker_compose_language_service",
    "yamlls",
    "bashls",
    "html",
    "cssls",
    "jsonls",
    "intelephense",
  })
end

return M
