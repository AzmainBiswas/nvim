vim.o.guifont = "FiraMono Nerd Font Mono:h12"
vim.g.neovide_corner_preference = "round"
vim.g.neovide_window_blurred = true
vim.g.neovide_opacity = 1
vim.g.neovide_normal_opacity = 1
vim.g.neovide_theme = 'auto'


require('onedark').setup {
    style = 'dark',
    transparent = false,
    code_style = {
        comments = 'none',
        keywords = 'none',
        functions = 'none',
        strings = 'none',
        variables = 'none'
    },
}
require('onedark').load()

local function zoom(factor)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * factor
end

local modes = { "n", "i", "v", "t" }

-- Keyboard
vim.keymap.set(modes, "<C-=>", function() zoom(1.1) end)
vim.keymap.set(modes, "<C-->", function() zoom(1 / 1.1) end)
vim.keymap.set(modes, "<C-0>", function() vim.g.neovide_scale_factor = 1.0 end)

-- Mouse
vim.keymap.set(modes, "<C-ScrollWheelUp>", function() zoom(1.1) end)
vim.keymap.set(modes, "<C-ScrollWheelDown>", function() zoom(1 / 1.1) end)
