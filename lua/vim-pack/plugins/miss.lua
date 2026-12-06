vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    -- { src = "https://github.com/nvim-mini/mini.icons",      version = 'stable' },
    "https://github.com/sindrets/diffview.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/folke/which-key.nvim",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/danymat/neogen",
    "https://github.com/brenoprata10/nvim-highlight-colors",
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
-- require("mini.statusline").setup()
require('neogen').setup({ snippet_engine = "luasnip" })
local opts = { noremap = true, silent = true }
vim.api.nvim_set_keymap("n", "<Leader>nf", ":lua require('neogen').generate()<CR>", opts)

-- require('render-markdown').setup({}) -- only mandatory if you want to set custom options
require('nvim-highlight-colors').setup({})
require("nvim-highlight-colors").turnOff()
