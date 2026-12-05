return {
  {
    "Mofiqul/vscode.nvim",
    opts = {
      -- Drop the editor background so kitty's background_opacity shows through
      transparent = true,
    },
    init = function()
      -- `transparent` only clears the editor background. Floats, the statusline and
      -- the winbar keep a solid one, which kitty draws as opaque boxes, so clear those too.
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "vscode",
        callback = function()
          if not require("vscode.config").opts.transparent then
            return
          end
          for _, group in ipairs({
            "NormalFloat",
            "FloatBorder",
            "FloatTitle",
            "StatusLine",
            "StatusLineNC",
            "TabLineFill",
            "WinBar",
            "WinBarNC",
          }) do
            local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
            hl.bg, hl.ctermbg = nil, nil
            vim.api.nvim_set_hl(0, group, hl)
          end
        end,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vscode",
    },
  },
}
