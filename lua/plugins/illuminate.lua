return {
  {
    "RRethy/vim-illuminate",
    event = "BufReadPost",
    config = function()
      require("illuminate").configure({
        delay = 200,
        large_file_cutoff = 2000,
        large_file_overrides = {
          providers = { "lsp" },
        },
      })

      vim.api.nvim_set_hl(0, "LspReferenceRead", {
        bg = "none",
      })

      vim.api.nvim_set_hl(0, "LspReferenceText", {
        bg = "none",
      })

      vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", {
        fg = "#919b9e",
        undercurl = true,

        sp = "#FF0000",
      })
      vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", {
        underline = false,
      })
      vim.api.nvim_set_hl(0, "LspReferenceWrite", {
        bg = "none",
      })
    end,
  },
}
