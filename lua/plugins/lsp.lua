return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      diagnostics = {
        virtual_text = false,
      },
      servers = {
        pyright = {
          mason = false,
          autostart = false,
        },
        basedpyright = {
          settings = {
            basedpyright = {
              disableOrganizeImports = false,
              analysis = {
                typeCheckingMode = "standard",
              },
            },
          },
        },
        move_analyzer = {
          cmd = { os.getenv("HOME") .. "/.cargo/bin/move-analyzer" },
          filetypes = { "move" },
          root_dir = require("lspconfig.util").root_pattern("Move.toml", ".git"),
        },
      },
    },
  },
  {
    "yanganto/move.vim",
    branch = "sui-move",
  },
}
