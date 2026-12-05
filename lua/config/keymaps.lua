-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Live grep - search file contents
vim.keymap.set("n", "<leader>fw", function()
  require("fzf-lua").live_grep()
end, { noremap = true, silent = true, desc = "Grep (live)" })

-- Switch to a solid background when whatever is behind kitty makes text hard to read
Snacks.toggle
  .new({
    name = "Transparent Background",
    get = function()
      return require("vscode.config").opts.transparent
    end,
    set = function(state)
      -- Pass a fresh color_overrides: vscode.nvim writes vscBack = "NONE" into its shared
      -- default table, which would otherwise keep the background clear after turning it off.
      require("vscode").setup({ transparent = state, color_overrides = {} })
      vim.cmd.colorscheme("vscode")
    end,
  })
  :map("<leader>uo")
