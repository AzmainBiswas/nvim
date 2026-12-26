vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    -- { src = "https://github.com/nvim-mini/mini.icons",      version = 'stable' },
    "https://github.com/sindrets/diffview.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/folke/which-key.nvim",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/brenoprata10/nvim-highlight-colors",
    { src = 'https://github.com/nvim-mini/mini.pairs', version = 'stable' },
    -- 'https://github.com/MeanderingProgrammer/render-markdown.nvim',
})

-- require("mini.icons").setup()
require('nvim-web-devicons').setup()
require("which-key").add({
    { "<leader>s", group = "setting" },
    { "<leader>g", group = "lsp" },
    { "<leader>q", group = "quickfix" }
})

require("gitsigns").setup()
require('mini.pairs').setup()

-- require('render-markdown').setup({}) -- only mandatory if you want to set custom options
require('nvim-highlight-colors').setup({})
require("nvim-highlight-colors").turnOff()
