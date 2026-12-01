local set = vim.keymap.set
-- set("n", "<CR>", ":")
-- set("n", "<C-b>", "<CMD>Ex<CR>")
-- set({ "n", "i", "s" }, "<C-S>", "<ESC><CMD>wa<CR>", { desc = "save all files." })
-- set({ "i", "n", "s" }, "<C-x><C-s>", "<ESC><CMD>wa<ESC>", { desc = "Save File" })

set("n", "<M-q>", "<CMD>:q<CR>")
set("t", "<ESC><ESC>", "<C-\\><C-n>") -- escep from terminla mode
set({"i", "c", "v"}, "<C-c>", "<ESC>") 
-- vim.keymap.set("t", "<ESC>", "<C-\\><C-n>") -- escep from terminla mode



set("n", "<leader>x", "<CMD>.lua<CR>", { desc = "run current lua file" })
set("n", "<leader><leader>", function()
    vim.cmd("so")
end, { desc = "sorce current file." })

set("v", "J", ":m '>+1<CR>gv=gv")
set("v", "K", ":m '<-2<CR>gv=gv")

set("n", "Q", "gqq")
set("n", "J", "mzJ`z")
set("n", "<C-d>", "<C-d>zz")
set("n", "<C-u>", "<C-u>zz")
set("n", "n", "nzzzv")
set("n", "N", "Nzzzv")

-- next greatest remap ever : asbjornhaland
set({ "n", "v" }, "<leader>y", [["+y]])
set("n", "<leader>y", [["+y]])

-- Window
set("n", "<M-w>", "<C-w>w", { desc = "Cycle to next window" })
set("t", "<M-w>", "<C-\\><C-n><C-w>w", { desc = "Cycle to next window from terminal" })
set("n", "<M-d>", "<Cmd>bdelete<CR>", { desc = "Delete current buffer" })
set("n", "<M-x>", "<C-w>x", { desc = "Swap current window with next" })

set("n", "<M-e>", ":e %:h", { desc = "Open file in current window" })
-- Open a file in a new vertical split (side-by-side)
set("n", "<M-v>", ":vsplit %:h/", { desc = "Open file in vertical split" })

-- resize vim window
set("n", "<M-,>", "<c-w>5<")
set("n", "<M-.>", "<c-w>5>")
set("n", "<M-t>", "<C-W>+")
set("n", "<M-s>", "<C-W>-")

-- set("n", "-", function()
--     vim.cmd("Ex")
-- end, { desc = "open file exploer" })

set("n", "<leader>qo", "<ESC><CMD>copen<CR>", { desc = "open Quickfix" })
set("n", "<leader>qq", "<ESC><CMD>cclose<CR>", { desc = "close Quickfix" })
set("n", "<leader>qn", "<ESC><CMD>cnext<CR>", { desc = "next Quickfix" })
set("n", "<leader>qp", "<ESC><CMD>cprevious<CR>", { desc = "prev Quickfix" })
set("n", "<leader>qe", function() vim.diagnostic.setqflist() end, { desc = "prev Quickfix" })
set("n", "<M-j>", "<ESC><CMD>cnext<CR>", { desc = "next Quickfix" })
set("n", "<M-k>", "<ESC><CMD>cprevious<CR>", { desc = "prev Quickfix" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function(event)
    set("n", "q", "<cmd>cclose<cr>", { buffer = event.buf, silent = true })
  end,
})

-- spell checker
set("n", "<leader>ss", "<CMD>:setlocal spell! spelllang=en_us<CR>", { desc = "set spell" })

-- custome function floating terminal
-- set('n', '<leader>oc', function() vim.cmd("e ~/.config/nvim/") end, { desc = 'open vim config file' })
set('n', '<leader>oc', function() vim.cmd("e ~/AppData/Local/nvim/") end, { desc = 'open vim config file' })

set("n", "<leader>cp", function()
    local path = vim.fn.expand("%:p")
    vim.fn.setreg("+", path)
    print("file: " .. path)
end, { desc = "Copy full file path" })

--  See `:help wincmd` for a list of all window commands
set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- very sad for this but ...
set("n", "<C-Left>", "<C-w><C-h>")
set("n", "<C-Right>", "<C-w><C-L>")
set("n", "<C-Up>", "<C-w><C-k>")
set("n", "<C-Down>", "<C-w><C-j>")

-- some kymaps
-- vim.cmd [[
-- inoremap " ""<left>
-- inoremap ' ''<left>
-- inoremap ( ()<left>
-- inoremap [ []<left>
-- inoremap { {}<left>
-- inoremap {<CR> {<CR>}<ESC>O
-- inoremap {;<CR> {<CR>};<ESC>O
-- ]]

set('i', '<c-space>', function()
    vim.lsp.completion.get()
end)
set("n", "grd", function() vim.diagnostic.setqflist() end, { desc = "Quick Fix diagnostic" })
set("n", "<M-S-f>", function() vim.lsp.buf.format() end, { desc = "format buffer" })
set("n", "grl", function()
    if vim.lsp.inlay_hint then
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
    end
end, { desc = "inlay_hint enable" })


