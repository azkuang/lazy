-- Format edk2 C/H files with EDK2's Uncrustify config; other C files fall back to clangd.
local function edk2_cfg(dir)
  local found = vim.fs.find(".pytool/Plugin/UncrustifyCheck/uncrustify.cfg", {
    path = dir,
    upward = true,
  })[1]
  return found
end

return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      c = { "edk2_uncrustify" },
      cpp = { "edk2_uncrustify" },
    },
    formatters = {
      edk2_uncrustify = {
        command = "uncrustify",
        stdin = true,
        args = function(_, ctx)
          return { "-q", "-l", "C", "-c", edk2_cfg(ctx.dirname) }
        end,
        condition = function(_, ctx)
          return edk2_cfg(ctx.dirname) ~= nil
        end,
      },
    },
  },
}
