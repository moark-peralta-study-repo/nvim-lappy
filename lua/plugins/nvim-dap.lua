return {
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")
      local keymap = vim.keymap
      local opts = { noremap = true, silent = true }

      -- Language adapters: `dap` must exist before they touch it, so this
      -- runs here instead of at startup. Each one registers a `<leader>dl`
      -- launch/diagnostics key for its own filetype.
      -- (js/ts is intentionally left out for now, see lua/config/dap_lang.lua)
      local lang = require("config.dap_lang")
      lang.go()
      lang.rust()
      lang.java()

      -- Start / Continue
      keymap.set("n", "<F5>", dap.continue, { desc = "Debug Continue" })

      -- Step
      keymap.set("n", "<F10>", dap.step_over, { desc = "Step Over" })
      keymap.set("n", "<F11>", dap.step_into, { desc = "Step Into" })
      keymap.set("n", "<F12>", dap.step_out, { desc = "Step Out" })

      -- Breakpoints
      keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
      keymap.set("n", "<leader>dB", function()
        dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
      end, { desc = "Conditional Breakpoint" })

      -- Debug actions
      keymap.set("n", "<leader>dr", dap.repl.toggle, { desc = "Toggle REPL" })
      keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run Last Debug" })
      keymap.set("n", "<leader>dt", dap.terminate, { desc = "Terminate Debug" })
      keymap.set("n", "<leader>dC", dap.disconnect, { desc = "Disconnect Debug" })
    end,
    dependencies = {
      "nvim-dap-go",
      -- mason actually installs delve
      { "mason-org/mason.nvim", opts = { ensure_installed = { "delve" } } },
    },
  },

  {
    "igorlfs/nvim-dap-view",
    lazy = false,
    opts = {},
    config = function()
      local dap_view = require("dap-view")

      dap_view.setup({
        -- keep the window focused on the stopped line instead of the
        -- plugin's default section
        winbar = {
          default_section = "scopes",
          sections = { "scopes", "watches", "breakpoints", "threads", "repl" },
        },
        windows = {
          position = "below",
          size = 0.3,
        },
      })
      local keymap = vim.keymap
      local opts = { noremap = true, silent = true }

      -- UI
      keymap.set("n", "<leader>dv", "<cmd>DapViewToggle<CR>", opts)
      keymap.set("n", "<leader>do", "<cmd>DapViewOpen<CR>", opts)
      keymap.set("n", "<leader>dc", "<cmd>DapViewClose<CR>", opts)

      -- Sections
      keymap.set("n", "<leader>ds", "<cmd>DapViewSwitch scopes<CR>", opts)
      keymap.set("n", "<leader>dB", "<cmd>DapViewSwitch breakpoints<CR>", opts)
      keymap.set("n", "<leader>dW", "<cmd>DapViewSwitch watches<CR>", opts)
      keymap.set("n", "<leader>dT", "<cmd>DapViewSwitch threads<CR>", opts)
      keymap.set("n", "<leader>dR", "<cmd>DapViewSwitch repl<CR>", opts)
      keymap.set("n", "<leader>dE", "<cmd>DapViewSwitch exceptions<CR>", opts)

      -- Watch expressions
      keymap.set("n", "<leader>da", "<cmd>DapViewAddExpr<CR>", opts)
      keymap.set("n", "<leader>dx", "<cmd>DapViewDelete<CR>", opts)
      keymap.set("n", "<leader>de", "<cmd>DapViewEval<CR>", opts)
    end,
  },
}
