vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = { "*/templates/*.html", "*/templates/**/*.html" },
  command = "setfiletype htmldjango",
})
