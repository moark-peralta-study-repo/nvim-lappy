return {
  {
    "mg979/vim-visual-multi",
    branch = "master",
    init = function()
      -- Same keybinds as the old plugin.
      vim.g.VM_maps = {
        -- normal mode: start at the word under the cursor
        ["Find Under"] = "mp",
        -- visual mode: spawn cursors from the whole selection rather than the word
        ["Find Subword Under"] = "mp",
        -- select all occurrences of the word / of the visual selection
        ["Select All"] = "<A-S-n>",
        ["Visual All"] = "<A-S-n>",
        -- cycle occurrences / skip current
        ["Find Next"] = "<A-n>",
        ["Find Prev"] = "<A-p>",
        ["Skip Region"] = "<A-x>",
        -- old plugin's quit key
        ["Exit"] = "<Esc>",
      }
    end,
  },
}
