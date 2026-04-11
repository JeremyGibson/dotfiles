-- Rust LSP configuration with rust-analyzer
return {
  -- Configure nvim-lspconfig for Rust
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rust_analyzer = {
          settings = {
            ["rust-analyzer"] = {
              -- Enable cargo check on save
              checkOnSave = {
                command = "clippy", -- Use clippy instead of check for more lints
              },
              -- Inlay hints
              inlayHints = {
                enable = true,
                typeHints = true,
                parameterHints = true,
                chainingHints = true,
              },
              -- Cargo settings
              cargo = {
                allFeatures = true,
                loadOutDirsFromCheck = true,
              },
              -- Proc macro support
              procMacro = {
                enable = true,
              },
            },
          },
        },
      },
    },
  },

  -- Optional: Add rustaceanvim for enhanced Rust support
  -- Uncomment if you want more advanced Rust features
  -- {
  --   "mrcjkb/rustaceanvim",
  --   version = "^5",
  --   lazy = false,
  --   ft = { "rust" },
  --   opts = {
  --     server = {
  --       on_attach = function(client, bufnr)
  --         -- Custom keymaps can go here
  --       end,
  --     },
  --   },
  --   config = function(_, opts)
  --     vim.g.rustaceanvim = vim.tbl_deep_extend("keep", vim.g.rustaceanvim or {}, opts or {})
  --   end,
  -- },
}
