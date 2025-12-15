-- Read the docs: https://www.lunarvim.org/docs/configuration
-- Example configs: https://github.com/LunarVim/starter.lvim
-- Video Tutorials: https://www.youtube.com/watch?v=sFA9kX-Ud_c&list=PLhoH5vyxr6QqGu0i7tt_XoVK9v-KvZ3m6
-- Forum: https://www.reddit.com/r/lunarvim/
-- Discord: https://discord.com/invite/Xb9B4Ny


-- Diagnostic Features
vim.diagnostic.config({
  virtual_text = false, -- Do not show virtual text at the end of the line.
  signs = true, -- Show sign ( warning, error etc ) in the left gutter.
  update_in_insert= true, -- Update the diagnostic even when in insert mode.
  underline = true, -- Underline the troubling part of the code.
  severity_sort = true, -- For each line, should the diagnostics be sorted ( Error before Warnings etc )
  float = {
    border = "rounded", -- Draw the table with rounded borders.
    source = "if_many", -- Only show the source of the diagnostic, if there are multiple to show.
    header = "Oopsy Whoopsy", -- Optional text at the top of the floating window.
    prefix = "> ", -- Optional string prefixed to each diagnostic.
    win_opts = {
      wrap = true, -- Enables wrapping inside the window.
      linebreak = true, -- Break line to ensure that entire word is cut off instead of characters being trimmed.
    }
  }
})

vim.cmd([[
" Set the sign column in the left gutter to be always visible so that the code does not shift horizontally when they appear / disappear.
set signcolumn=yes 
" The nil argument is for the buffer, since we want to run the command across
" all buffers, we will have the argument passed as nil.
autocmd CursorHold * lua vim.diagnostic.open_float(nil, {focusable = false})
]])
