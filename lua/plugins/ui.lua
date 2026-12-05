return {
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight-night")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      filesystem = {
        -- Подсвечивать в дереве файл из активного окна и раскрывать путь до него
        follow_current_file = {
          enabled = true,
          leave_dirs_open = false, -- сворачивать папки, раскрытые автоматически
        },
        use_libuv_file_watcher = true, -- обновлять дерево при изменениях на диске
      },
      buffers = {
        follow_current_file = { enabled = true },
      },
    },
  },
}
