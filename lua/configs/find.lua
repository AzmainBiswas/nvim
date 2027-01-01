local ignore_globs = {
		"**/.git/*",
        -- Build outputs (Web, Rust, Java, etc.)
		"**/build/*", "**/dist/*", "**/target/*", "**/.next/*", "**/node_modules/*",
        -- Python environments and caches
		"**/.venv/*", "**/.env/*", "**/env/*", "**/venv/*", "**/__pycache__/*", "*.pyc",
        -- Other dependencies
		"**/vendor/*",
        -- Binaries and compiled files
		"*.o", "*.obj", "*.class", "*.dll", "*.exe",
        -- C# / .NET Build Artifacts (These get huge and are regenerated constantly)
		"**/bin/*", "**/obj/*",
        -- Packages and Dependencies
		"**/packages/*", -- Local NuGet packages (common in older .NET Framework solutions)
		"*.nupkg",       -- Packaged NuGet files
        -- IDE Caches and Local State
		"**/.vs/*",      -- Visual Studio local folder
		"**/.idea/*",    -- Rider/JetBrains cache (if you use it alongside Neovim)
        -- Test Outputs
		"**/TestResults/*",
        -- System and data files
		".DS_Store",
		"*.log",
}

local function rg_cmd()
    -- On Windows rg prints "\" paths, but with shellslash on, nvim passes "/" paths
    -- to findfunc, so files inside directories never matched (E345).
    -- Force "/" so both sides agree. On Linux this is already the default.
    local cmd = { "rg", "--files", "--hidden", "--path-separator", "/" }
    for _, g in ipairs(ignore_globs) do
        table.insert(cmd, "-g")
        table.insert(cmd, "!" .. g)
    end
    return cmd
end

local cache, cache_dir

function _G.RgFindFile(cmdarg, _cmdcomplete)
    local cwd = vim.fn.getcwd()
    if not cache or cache_dir ~= cwd then
        local files = vim.fn.systemlist(rg_cmd())
        -- rg exits with 1 when there are no files, 2 on errors
        if vim.v.shell_error > 1 then
            vim.notify(table.concat(files, "\n"), vim.log.levels.ERROR)
            return {}
        end
        cache, cache_dir = files, cwd
    end

    if cmdarg == "" then return cache end
    return vim.fn.matchfuzzy(cache, cmdarg)
end

vim.o.findfunc = "v:lua.RgFindFile"

vim.api.nvim_create_autocmd({ "DirChanged", "BufWritePost", "FocusGained" }, {
    callback = function() cache = nil end,
})
