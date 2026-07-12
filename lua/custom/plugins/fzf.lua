return {
  'ibhagwan/fzf-lua',
  -- optional for icon support
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  -- or if using mini.icons/mini.nvim
  -- dependencies = { "nvim-mini/mini.icons" },
  ---@module "fzf-lua"
  ---@type fzf-lua.Config|{}
  ---@diagnostic disable: missing-fields
  opts = {},
  ---@diagnostic enable: missing-fields
  ---
  keys = {
    -- Arquivos e Buffers
    { '<leader>sf', '<cmd>FzfLua files<cr>', desc = 'FzfLua files' },
    { '<leader>sb', '<cmd>FzfLua buffers<cr>', desc = 'FzfLua buffers' },
    { '<leader>sr', '<cmd>FzfLua oldfiles<cr>', desc = 'FzfLua recent files' },

    -- Busca de texto (Grep)
    { '<leader>sg', '<cmd>FzfLua live_grep<cr>', desc = 'FzfLua live grep' },
    { '<leader>sw', '<cmd>FzfLua grep_cword<cr>', desc = 'FzfLua grep word under cursor' },

    -- Git
    { '<leader>gc', '<cmd>FzfLua git_commits<cr>', desc = 'FzfLua git commits' },
    { '<leader>gb', '<cmd>FzfLua git_branches<cr>', desc = 'FzfLua git branches' },

    -- Listagem de comandos e keymaps
    { '<leader>sk', '<cmd>FzfLua keymaps<cr>', desc = 'FzfLua keymaps' },
    {
      '<leader>sn',
      function()
        require('fzf-lua').files {
          cwd = '~/.config/nvim',
          prompt = 'Nvim Config> ',
        }
      end,
      desc = 'Neovim files',
    },
  },
}
