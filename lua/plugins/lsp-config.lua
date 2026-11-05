return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local on_attach = function(client, bufnr)
        vim.keymap.set("n", "<leader>cd", vim.lsp.buf.definition, { desc = "Go to Definition", buffer = bufnr })
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.references, { desc = "References", buffer = bufnr })
        vim.keymap.set("n", "<leader>ch", vim.lsp.buf.hover, { desc = "Hover Info", buffer = bufnr })
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename", buffer = bufnr })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action", buffer = bufnr })
        vim.keymap.set("n", "<leader>cR", vim.lsp.buf.rename, { desc = "Code Rename", buffer = bufnr })
        vim.keymap.set("n", "<leader>cD", vim.lsp.buf.declaration, { desc = "Code Goto Declaration", buffer = bufnr })
        vim.keymap.set(
          "n",
          "<leader>ci",
          require("telescope.builtin").lsp_implementations,
          { desc = "Code Implementation", buffer = bufnr }
        )

        -- Diagnostics
        vim.keymap.set("n", "[d", function()
          vim.diagnostic.jump({ count = -1 })
        end, { desc = "Previous Diagnostic", buffer = bufnr })
        vim.keymap.set("n", "]d", function()
          vim.diagnostic.jump({ count = 1 })
        end, { desc = "Next Diagnostic", buffer = bufnr })
        vim.keymap.set("n", "<leader>dl", vim.diagnostic.setloclist, { desc = "Diagnostics List", buffer = bufnr })

        -- C lang
        if client.name == "clangd" then
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end
      end

      opts.servers.postgres_lsp = {
        capabilities = capabilities,
        on_attach = on_attach,
        filetypes = { "sql", "psql" },
      }

      opts.servers.basedpyright = {
        capabilities = capabilities,

        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "strict", -- off | basic | strict
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace",
            },
          },
        },
      }

      opts.servers.rust_analyzer = {
        enabled = false,
        capabilities = capabilities,
        on_attach = on_attach,
        settings = {
          ["rust-analyzer"] = {
            cargo = {
              allFeatures = true,
            },
            check = {
              command = "clippy",
            },
          },
        },
      }
      --
      opts.servers.racket_langserver = {}

      opts.servers.cssls = vim.tbl_deep_extend("force", opts.servers.cssls or {}, {
        capabilities = capabilities,
        settings = {
          css = {
            validate = true,
            lint = {
              unknownAtRules = "ignore",
            },
          },
          scss = { validate = true },
          less = { validate = true },
        },
        on_attach = on_attach,
      })

      -- opts.servers.eslint = vim.tbl_deep_extend("force", opts.servers.eslint or {}, {
      --   capabilities = capabilities,
      --   on_attach = function(client, bufnr)
      --     on_attach(client, bufnr)
      --
      --     vim.api.nvim_create_autocmd("BufWritePre", {
      --       buffer = bufnr,
      --       callback = function()
      --         if vim.lsp.get_clients({ bufnr = bufnr, name = "eslint" })[1] then
      --           vim.cmd("EslintFixAll")
      --         end
      --       end,
      --     })
      --   end,
      --   settings = {
      --     workingDirectory = { mode = "location" },
      --   },
      -- })
      --
      opts.servers.emmet_ls = {
        capabilities = capabilities,
        filetypes = {
          "html",
          "css",
          "scss",
          "vue",
          "svelte",
        },

        init_options = {
          html = {
            options = {
              ["bem.enabled"] = true,
            },
          },
        },

        on_attach = on_attach,
      }

      opts.servers.lua_ls = vim.tbl_deep_extend("force", opts.servers.lua_ls or {}, {
        capabilities = capabilities,
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            codeLens = { enable = true },
            completion = { callSnippet = "Replace" },
            hint = { enable = true },
          },
        },
        codelens = { enabled = true },
        on_attach = on_attach,
      })

      opts.servers.ts_ls = {
        capabilities = capabilities,
        on_attach = on_attach,
        filetypes = {
          "javascript",
          "javascriptreact",
          "typescript",
          "typescriptreact",
        },
        settings = {
          typescript = {
            preferences = {
              includePackageJsonAutoImports = "on",
              importModuleSpecifierPreference = "relative",
              importModuleSpecifierEnding = "auto",
              quotePreference = "double",
            },
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayParameterTypeHints = true,
            },
            updateImportsOnFileMove = { enabled = "always" },
          },

          javascript = {
            preferences = {
              includePackageJsonAutoImports = "on",
              importModuleSpecifierPreference = "relative",
              importModuleSpecifierEnding = "auto",
              quotePreference = "double",
            },
          },

          completions = {
            completeFunctionCalls = true,
          },
        },
      }

      opts.servers.tailwindcss = vim.tbl_deep_extend("force", opts.servers.tailwindcss or {}, {
        capabilities = capabilities,
        on_attach = on_attach,
        filetypes = {
          "html",
          "css",
          "typescript",
          "typescriptreact",
          "javascript",
          "javascriptreact",
        },
      })

      opts.servers.clangd = vim.tbl_deep_extend("force", opts.servers.clang or {}, {
        capabilities = capabilities,
        on_attach = on_attach,
        filetypes = {
          "c",
          "cpp",
        },
      })

      vim.g.get_lsp_capabilities = capabilities
    end,

    init = function()
      vim.lsp.handlers["$/progress"] = function() end
    end,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      automatic_installation = true,
      -- Debug adapters / Java debug bundles: installed by mason itself because
      -- they are not LSP servers (`automatic_installation` only covers those).
      ensure_installed = {
        "delve",
        "codelldb",
        "java-debug-adapter",
        "java-test",
      },
      handlers = {
        jdtls = function() end,
      },
    },
  },

  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
  },
  {
    "glepnir/lspsaga.nvim",
    branch = "main",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lspsaga").setup({
        code_action = {
          num_shortcut = true,
          keys = { quit = "q", exec = "<CR>" },
        },
        lightbulb = { enable = false },
        hover = { max_width = 80 },
      })

      vim.keymap.set("n", "<A-CR>", "<cmd>Lspsaga code_action<CR>", { silent = true, desc = "Code Action (Alt+Enter)" })
      vim.keymap.set("v", "<A-CR>", "<cmd>Lspsaga range_code_action<CR>", { silent = true })
      vim.keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>", { silent = true, desc = "Hover Docs" })
      vim.keymap.set("n", "gr", "<cmd>Lspsaga lsp_finder<CR>", { silent = true, desc = "References / Definitions" })
      vim.keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", { silent = true, desc = "Rename Symbol" })
    end,
  },
}
