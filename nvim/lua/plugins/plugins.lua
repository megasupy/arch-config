return {
  {
    "nvim-mini/mini.pairs",
    enabled = false,
  },
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          numbers = "ordinal",
        },
      })
    end,
  },
  {
    "mason-org/mason.nvim",
    lazy = true,
    config = function()
      require("mason").setup({

        registries = {

          "github:Crashdummyy/mason-registry",

          "github:mason-org/mason-registry",
        },
      })
    end,
  },
  {
    "seblyng/roslyn.nvim",
    ft = "cs",
    opts = {
      filewatching = "roslyn",
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
          cpp = { "clang_format" },
          c = { "clang_format" },
      },
      format_on_save = {
          timeout_ms = 500,
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gdscript = {},
        pyright = {
          settings = {
            python = {
              analysis = {
                extraPaths = { vim.fn.expand("~/projects/pi-intro/typings") },
                autoSearchPaths = true,
              },
            },
          },
        },
        arduino_language_server = {
          -- This is only going to work for pico btw.
          cmd = {
              "arduino-language-server",
              "-cli-config", vim.fn.expand("~/.arduino15/arduino-cli.yaml"),
              "-fqbn",
              "rp2040:rp2040:rpipicow"
          }
        },
        sqls = {
            settings = {
                sqls = {
                    connections = {
                        {
                        driver = 'mysql',
                        dataSourceName = 'root:root@tcp(127.0.0.1:13306)/world',
                        },
                        {
                        driver = 'postgresql',
                        dataSourceName = 'host=127.0.0.1 port=5432 dbname=springbootdb sslmode=disable',
                        },
                    },
                },
            },
        }
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "gdscript", "arduino_language_server", "odin", "c_sharp", "java"},
    }
  },
}
