return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
    servers = {
      ["*"] = {
        keys = {
          { "<leader>ca", vim.lsp.buf.code_action, desc = "Code Action", has = "codeAction" },
          {
            "<leader>cR",
            function()
              Snacks.rename.rename_file()
            end,
            desc = "Rename File",
            has = { "workspace/didRenameFiles", "workspace/willRenameFiles" },
          },
        },
      },

      phpantom_lsp = {},
      pyright = {},

      tailwindcss = {
        filetypes_exclude = { "markdown", "php" },
        settings = {
          tailwindCSS = {
            includeLanguages = {
              elixir = "html-eex",
              eelixir = "html-eex",
              heex = "html-eex",
            },
          },
        },
      },

    },
  },
}
