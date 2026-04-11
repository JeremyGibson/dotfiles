-- Configure conform.nvim for HTML and other formatters
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      -- Go formatting
      go = { "goimports", "gofmt" },

      -- HTML formatting with prettier
      html = { "prettier" },

      -- Also format related web files
      css = { "prettier" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },

      -- Django templates
      htmldjango = { "djlint" },

      -- Python formatting (if you want it)
      python = { "ruff_format" },
    },

    formatters = {
      prettier = {
        prepend_args = {
          "--print-width", "200",
          "--tab-width", "2",
          "--use-tabs", "false",
          "--single-quote", "false",
          "--trailing-comma", "es5",
          "--bracket-spacing", "true",
          "--html-whitespace-sensitivity", "strict",
        },
      },
    },
  },
}
