return {
  -- LSP
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("nvchad.configs.lspconfig").defaults()
      require("configs.lspconfig").setup()
    end,
  },

  -- Go tooling
  {
    "ray-x/go.nvim",
    ft = "go",
    config = function()
      require("go").setup()
    end,
  },

  -- Floating terminal
  {
    "akinsho/toggleterm.nvim",
    keys = { [[<C-\>]] },
    cmd = { "ToggleTerm", "TermExec" },
    opts = {
      open_mapping = [[<C-\>]],
      direction = "float",
      size = 20,
    },
  },

  -- Project management
  {
    "ahmedkhalf/project.nvim",
    event = "VeryLazy",
    config = function()
      require("project_nvim").setup({
        detection_methods = { "pattern" },
        patterns = { ".git", "Makefile", "composer.json", "go.mod" },
      })
    end,
  },

  -- Test runner
  {
    "nvim-neotest/neotest",
    cmd = "Neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "nvim-neotest/neotest-go",
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-go"),
        },
      })
    end,
  },

  -- Debug adapter
  {
    "mfussenegger/nvim-dap",
    keys = {
      { "<leader>dc", function() require("dap").continue() end, desc = "DAP continue" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "DAP breakpoint" },
      { "<leader>di", function() require("dap").step_into() end, desc = "DAP step into" },
      { "<leader>do", function() require("dap").step_over() end, desc = "DAP step over" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "DAP step out" },
      { "<leader>dr", function() require("dap").repl.open() end, desc = "DAP REPL" },
    },
    config = function()
      local dap = require "dap"
      local php_debug_adapter = vim.fn.stdpath "data" .. "/mason/bin/php-debug-adapter"

      dap.adapters.php = {
        type = "executable",
        command = php_debug_adapter,
      }

      dap.configurations.php = {
        {
          type = "php",
          request = "launch",
          name = "Listen for Xdebug",
          port = 9003,
        },
      }
    end,
  },

  -- Comment toggling
  {
    "numToStr/Comment.nvim",
    keys = {
      { "gc", mode = { "n", "v" } },
      { "gb", mode = { "n", "v" } },
    },
    config = function()
      require("Comment").setup()
    end,
  },

  -- DB client
  {
    "tpope/vim-dadbod",
    dependencies = {
      "kristijanhusak/vim-dadbod-ui",
      "kristijanhusak/vim-dadbod-completion",
    },
    cmd = { "DB", "DBUI" },
    config = function()
      vim.g.db_ui_auto_execute_table_helpers = 1
    end,
  },

  -- TODO highlight
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TodoQuickFix", "TodoLocList", "TodoTelescope" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- Formatters by filetype
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
      formatters_by_ft = {
        go = { "gofumpt", "goimports-reviser" },
        lua = { "stylua" },
        json = { "fixjson" },
        make = { "checkmake" },
      },
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        local enabled = { go = true, lua = true, json = true, make = true }

        if not enabled[ft] then
          return
        end

        return { timeout_ms = 500, lsp_format = "fallback" }
      end,
    },
  },
}
