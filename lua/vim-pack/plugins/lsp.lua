vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/williamboman/mason.nvim",
    "https://github.com/williamboman/mason-lspconfig.nvim",
    { src = "https://github.com/l3mon4d3/LuaSnip", version = vim.version.range("2.*") },
    "https://github.com/rafamadriz/friendly-snippets",
    "https://github.com/j-hui/fidget.nvim",
    -- 'https://github.com/saghen/blink.lib',
    -- 'https://github.com/saghen/blink.cmp'
})

require("fidget").setup()
-- vim.notify = require("fidget").notify
require("mason").setup()
require("mason-lspconfig").setup({
    automatic_enable = true
})

local luasnip = require('luasnip')
luasnip.config.setup({
    enable_autosnippets = true,
})
require('luasnip.loaders.from_vscode').lazy_load()
-- local ls = require("luasnip")

-- vim.keymap.set({ "i" }, "<C-K>", function() ls.expand() end, { silent = true })
-- vim.keymap.set({ "i", "s" }, "<C-L>", function() ls.jump(1) end, { silent = true })
-- vim.keymap.set({ "i", "s" }, "<C-J>", function() ls.jump(-1) end, { silent = true })
--
-- vim.keymap.set({ "i", "s" }, "<C-E>", function()
--     if ls.choice_active() then
--         ls.change_choice(1)
--     end
-- end, { silent = true })

-- blink
-- local border = "none"
-- local border = { "┌", "─", "┐", "│", "┘", "─", "└", "│" }
--
-- require('blink.cmp').setup({
--     keymap = {
--         preset = 'default',
--         ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
--         ["<C-X><C-O>"] = { "show", "show_documentation", "hide_documentation" },
--         ['<Tab>'] = { 'select_next', 'fallback' },
--         ["<CR>"] = { "select_and_accept", "fallback" },
--     },
--     sources = {
--         default = { 'lsp', 'path', 'snippets', 'buffer' },
--     },
--     appearance = {
--         use_nvim_cmp_as_default = true,
--     },
--     completion = {
--         menu = {
--             auto_show = false, -- disable auto show
--             border = border,
--             draw = { treesitter = { 'lsp' } }
--         },
--         documentation = {
--             auto_show = true,
--             auto_show_delay_ms = 100,
--             window = {
--                 border = border,
--             },
--         },
--         ghost_text = {
--             enabled = true,
--         }
--     },
--     signature = { enabled = true, window = { border = 'rounded' } },
--     fuzzy = {
--         implementation = "prefer_rust_with_warning"
--     },
--     cmdline = {
--         keymap = {
--             preset = 'cmdline',
--         },
--         completion = { menu = { auto_show = false } },
--     },
-- })
--
-- vim.lsp.config("*", {
--     capabilities = require("blink.cmp").get_lsp_capabilities(),
-- })
