return {
  {
    "williamboman/mason.nvim",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    },
    config = function(_, opts)
      require("mason").setup(opts)
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("mason-lspconfig").setup({
        automatic_installation = true,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.config('intelephense', {
        settings = {
          intelephense = {
            environment = {
              includePaths = {
                "D:/Visual_Studio_Code_stuff/carmen-site-wordpress/vendor/php-stubs/wordpress-stubs",
                "D:/path/to/carmen-site-blocks/vendor/php-stubs/wordpress-stubs",
                "D:/path/to/carmen-site-blocks/vendor/php-stubs/acf-pro-stubs",
              }
            },
            files = {
              maxSize = 500000000
            }
          }
        }
      })
      vim.lsp.enable('intelephense')
    end,
  },
}
