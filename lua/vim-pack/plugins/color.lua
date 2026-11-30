vim.pack.add({
    { src = "https://github.com/catppuccin/nvim",       name = "catppuccin" },
    "https://github.com/folke/tokyonight.nvim",
    { src = "https://github.com/rose-pine/neovim",      name = "rose-pine" },
    -- "https://github.com/ellisonleao/gruvbox.nvim"
    -- { src = "https://github.com/maxmx03/solarized.nvim" },
    -- { src = "https://github.com/ntbbloodbath/doom-one.nvim" },
    { src = "https://github.com/navarasu/onedark.nvim" },
})


-- vim.cmd.colorscheme("habamax")
-- vim.cmd.colorscheme("catppuccin-mocha")
-- vim.cmd.colorscheme("rose-pine")
-- vim.cmd.colorscheme("solarized")
-- vim.cmd.colorscheme("tokyonight-night")
-- vim.cmd.colorscheme("doom-one")
-- vim.cmd.colorscheme("slate")
-- vim.cmd.colorscheme("retrobox")
-- vim.cmd.colorscheme("gruvbox")
-- vim.cmd.colorscheme("default")

-- one dark theme
require('onedark').setup {
    style = 'dark',
    transparent = true,
    code_style = {
        comments = 'none',
        keywords = 'none',
        functions = 'none',
        strings = 'none',
        variables = 'none'
    },
}
require('onedark').load()

