function PackGet()
    local buf = vim.api.nvim_create_buf(false, true)
    vim.bo[buf].buftype = "nofile"
    vim.bo[buf].bufhidden = "wipe"
    vim.bo[buf].swapfile = false

    local packages = vim.iter(vim.pack.get()):map(function(x) return x.spec.name end):totable()

    vim.cmd("vsplit")
    vim.api.nvim_win_set_buf(0, buf) -- attach buffer to window
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, packages)
    vim.api.nvim_set_current_buf(buf)
end

function PackClean()
    local actives = {}
    local unused = {}

    for _, plugin in ipairs(vim.pack.get()) do
        actives[plugin.spec.name] = plugin.active
    end

    for _, plugin in ipairs(vim.pack.get()) do
        if not actives[plugin.spec.name] then
            table.insert(unused, plugin.spec.name)
        end
    end

    if #unused == 0 then
        print("No unused plugins.")
        return
    end

    for _, p in ipairs(unused) do
        print(p)
    end
    local choice = vim.fn.confirm("Want to Remove?", "&Y\n&N", 2)
    if choice == 1 then
        vim.pack.del(unused)
    end
end

vim.api.nvim_create_user_command("PackGet", PackGet, {})
vim.api.nvim_create_user_command("PackClean", PackClean, {})
vim.api.nvim_create_user_command("PackUpdate", function() vim.pack.update() end, {})
