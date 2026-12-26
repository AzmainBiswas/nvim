--[[
function _G.get_active_lsps()
    local buf_clients = vim.lsp.get_clients({ bufnr = 0 })
    if next(buf_clients) == nil then
        return ""
    end

    local client_names = {}
    for _, client in pairs(buf_clients) do
        table.insert(client_names, client.name)
    end

    -- Returns something like "[lua_ls, vtsls]"
    return "⚙️" .. table.concat(client_names, ", ") .. ""
end

vim.opt.laststatus = 2 -- remove status line, just for test
vim.o.showmode = false
vim.o.statusline = "%f %h%w%m%r%q %{%v:lua.get_active_lsps()%} %= %-14.(%l:%L,%c%V%) %P %y"
--]]

vim.o.laststatus = 2 -- every window gets a statusline (0 hides it)
vim.o.showmode = true

local function escape(text)
    return (text:gsub('%%', '%%%%'))
end

local function get_active_lsps()
    local names = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        table.insert(names, client.name)
    end
    return #names > 0 and ('⚙️ ' .. escape(table.concat(names, ', '))) or ''
end

local function get_branch()
    local name = vim.b.git_branch
    return name and name ~= '' and ('  ' .. escape(name) .. ' ') or ''
end

local function get_diagnostics()
    local count = vim.diagnostic.count(0)
    local icons = { '❌', '⚠️', 'ℹ️', '💡' } -- error, warning, info, hint
    -- local icons = { '✗', '▲', '●', '◆' }  -- error, warning, info, hint
    -- local icons = { 'E:', 'W:', 'I:', 'H:' }  -- error, warning, info, hint
    local parts = {}
    for severity, icon in ipairs(icons) do
        if count[severity] then
            table.insert(parts, icon .. ' ' .. count[severity])
        end
    end
    return table.concat(parts, ' ')
end

local modes = {
    n = 'NORMAL',
    i = 'INSERT',
    v = 'VISUAL',
    V = 'V-LINE',
    ['\22'] = 'V-BLOCK',
    R = 'REPLACE',
    c = 'COMMAND',
    s = 'SELECT',
    t = 'TERMINAL',
}

function _G.my_statusline()
    -- Only show the mode in the window you're working in
    local active = vim.api.nvim_get_current_win() == tonumber(vim.g.actual_curwin)
    local mode = active and '[' .. (modes[vim.api.nvim_get_mode().mode:sub(1, 1)] or '?') .. ']' or ''

    return table.concat({
        ' ' .. mode,
        get_branch(),
        '%f %h%w%m%r%q', -- file name and flags
        get_diagnostics(),
        '%=',
        get_active_lsps(),
        ' ',
        '%-14.(%l:%L,%c%V%)', -- line:total, column
        '%P',                 -- position in file
        '%y ',                -- filetype
    }, ' ')
end

vim.o.statusline = '%{%v:lua.my_statusline()%}'

local group = vim.api.nvim_create_augroup('MyStatusline', { clear = true })
vim.api.nvim_create_autocmd({ 'LspAttach', 'LspDetach', 'DiagnosticChanged', 'ModeChanged' }, {
    group = group,
    callback = vim.schedule_wrap(function() vim.cmd('redrawstatus!') end),
})

vim.api.nvim_create_autocmd({ 'BufEnter', 'FocusGained' }, {
    group = group,
    callback = function(args)
        if vim.bo[args.buf].buftype ~= '' or vim.fn.executable('git') == 0 then return end
        local dir = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ':p:h')
        vim.system({ 'git', '-C', dir, 'branch', '--show-current' }, { text = true },
            vim.schedule_wrap(function(result)
                if not vim.api.nvim_buf_is_valid(args.buf) then return end
                vim.b[args.buf].git_branch = result.code == 0 and vim.trim(result.stdout) or ''
                vim.cmd('redrawstatus')
            end))
    end,
})
