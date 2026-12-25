vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.o.laststatus = 2

require('vim._core.ui2').enable({
    enable = true,
    msg = {
        target = 'cmd',
        dialog = {
          height = 1,
        },
        msg = {
          height = 0.5,
        },
        pager = {
          height = 0.999,
        },
    }
})
-- require("lazy.lazy")
require("vim-pack")

require("configs.statusline")
require("configs.options")
require("configs.keymaps")
require("configs.autocmds")
require("configs.flowterm")
require("configs.terminal")
require("configs.vimpack")
require("configs.build")
require("configs.grep")
require("configs.lsp")
require("configs.format_md_table")
require("configs.license")
require("configs.utils")
require("configs.find")

vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nvim.difftool")
vim.cmd.packadd("cfilter")

if vim.g.neovide then
    require("configs.neovide")
end

-- insert current time.
vim.api.nvim_create_user_command("Now", function()
    local date = tostring(os.date("%Y-%m-%d %I:%M:%S %p"));
    vim.api.nvim_put({ date }, "c", true, true);
end, {})
