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

vim.o.statusline = "%f %h%w%m%r%q %{%v:lua.get_active_lsps()%} %= %-14.(%l:%L,%c%V%) %P %y"

