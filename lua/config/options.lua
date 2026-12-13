-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- EDK2 metadata files (.dsc/.dec/.inf/.fdf) are INI-like; default detection is conf/inform.
vim.filetype.add({
  extension = { dsc = "dosini", dec = "dosini", inf = "dosini", fdf = "dosini" },
})
