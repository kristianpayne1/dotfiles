-- Picker preview: just line numbers in the gutter. By default it inherits LazyVim's statuscolumn
-- (sign column, number, then fold/git column), whose sign and fold columns are always empty in a
-- preview and take ~4 of the narrow panel's columns.
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      win = {
        preview = {
          wo = { statuscolumn = "", signcolumn = "no", foldcolumn = "0" },
        },
      },
    },
  },
}
