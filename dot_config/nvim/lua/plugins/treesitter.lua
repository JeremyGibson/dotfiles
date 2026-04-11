return {
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    -- Remove jsonc from ensure_installed if it exists (jsonc uses json parser)
    if opts.ensure_installed then
      opts.ensure_installed = vim.tbl_filter(function(lang)
        return lang ~= "jsonc"
      end, opts.ensure_installed)
    end

    -- Use json parser for jsonc files
    vim.treesitter.language.register("json", "jsonc")

    return opts
  end,
}
