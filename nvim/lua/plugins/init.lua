return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- load before saving so format_on_save can run
    cmd = "ConformInfo",
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "christoomey/vim-tmux-navigator",
    lazy = false,  -- load immediately, needed for the tmux handoff to work correctly
  },

  {
    "nvim-pack/nvim-spectre",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Spectre",
    keys = {
      { "<leader>S",  function() require("spectre").toggle() end, desc = "Spectre: toggle" },
      { "<leader>sw", function() require("spectre").open_visual({ select_word = true }) end, desc = "Spectre: search word" },
      { "<leader>sw", function() require("spectre").open_visual() end, mode = "v", desc = "Spectre: search selection" },
      { "<leader>sp", function() require("spectre").open_file_search({ select_word = true }) end, desc = "Spectre: search in file" },
    },
    opts = {
      -- macOS ships BSD sed, which needs an empty argument after -i
      replace_engine = {
        ["sed"] = { cmd = "sed", args = { "-i", "", "-E" } },
      },
    },
  },

  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("harpoon"):setup()
    end,
    keys = {
      { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon: add file" },
      { "<leader>H", function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end, desc = "Harpoon: menu" },
      { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon: file 1" },
      { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon: file 2" },
      { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon: file 3" },
      { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon: file 4" },
      { "[h", function() require("harpoon"):list():prev() end, desc = "Harpoon: prev file" },
      { "]h", function() require("harpoon"):list():next() end, desc = "Harpoon: next file" },
    },
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
