---@type vim.lsp.Config
vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            workspace = {
                preloadFileSize = 10000,
                library = {
                    vim.env.VIMRUNTIME,
                }
            },
        },
    },
})

-- vim.lsp.enable({ 'roslyn_ls', 'omnisharp' })
vim.lsp.enable({ 'omnisharp' })

vim.diagnostic.config({
    update_in_insert = false,
    -- underline = true,
    virtual_lines = false,
    -- virtual_text = true,
    severity_sort = true,
    virtual_text = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
    underline = {
        severity = { min = vim.diagnostic.severity.WARN },
    },
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and (client.name == "roslyn_ls" or client.name == "omnisharp") then
            vim.lsp.semantic_tokens.enable(false, {
                bufnr = args.buf,
            })
        end
    end,
})

-- native complition
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method('textDocument/completion') then
            vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
            -- vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'popup', 'fuzzy' }
            vim.opt.complete = 'o,.,w,b,u'
            -- vim.opt.complete = 'o'
            vim.lsp.completion.enable(true, client.id, ev.buf, {
                autotrigger = true,
            })
        end
    end
})

-- vim.keymap.set('i', '<Tab>', function()
--     if vim.fn.pumvisible() == 1 then
--         return vim.api.nvim_replace_termcodes('<C-y>', true, true, true)
--     else
--         return vim.api.nvim_replace_termcodes('<Tab>', true, true, true)
--     end
-- end, { expr = true, noremap = true })


vim.keymap.set('i', '<c-space>', function()
    vim.lsp.completion.get()
end)

local function term_code(keys)
  return vim.api.nvim_replace_termcodes(keys, true, true, true)
end

vim.keymap.set({ 'i', 's' }, '<Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return term_code('<C-y>')                                -- accept completion
  elseif vim.snippet.active({ direction = 1 }) then
    return term_code('<Cmd>lua vim.snippet.jump(1)<CR>')     -- next snippet field
  else
    return term_code('<Tab>')                                -- normal tab
  end
end, { expr = true, silent = true, replace_keycodes = false })

vim.keymap.set({ 'i', 's' }, '<S-Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return term_code('<C-p>')
  elseif vim.snippet.active({ direction = -1 }) then
    return term_code('<Cmd>lua vim.snippet.jump(-1)<CR>')
  else
    return term_code('<S-Tab>')
  end
end, { expr = true, silent = true, replace_keycodes = false })

vim.keymap.set({ "i", "s" }, "<C-k>", function()
  if vim.snippet.active({ direction = 1 }) then
    return "<Cmd>lua vim.snippet.jump(1)<CR>"
  end
end, { expr = true, silent = true })

vim.keymap.set({ "i", "s" }, "<C-j>", function()
  if vim.snippet.active({ direction = -1 }) then
    return "<Cmd>lua vim.snippet.jump(-1)<CR>"
  end
end, { expr = true, silent = true })
