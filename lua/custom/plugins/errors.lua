return {
  'rachartier/tiny-inline-diagnostic.nvim',
  event = 'VeryLazy',
  priority = 1000,
  config = function()
    require('tiny-inline-diagnostic').setup {
      preset = 'powerline',
    }
    vim.diagnostic.config {
      virtual_text = false,
      linehl = {
        [vim.diagnostic.severity.ERROR] = 'DiagnosticErrorLn',
        [vim.diagnostic.severity.WARN] = 'DiagnosticWarnLn',
        [vim.diagnostic.severity.INFO] = 'DiagnosticInfoLn',
        [vim.diagnostic.severity.HINT] = 'DiagnosticHintLn',
      },
    } -- Disable Neovim's default virtual text diagnostics
  end,
}
