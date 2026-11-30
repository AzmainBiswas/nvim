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
    local cmd = { "rg", "--files", "--hidden" }
    for _, g in ipairs(ignore_globs) do
        table.insert(cmd, "-G")
        table.insert(cmd, g)
    end

    return cmd
end

local cache
function _G.RgFindFile(cmdarg, _cmdcomplete)
    cache = cache or vim.fn.systemlist(rg_cmd())
    if cmdarg == "" then return cache end
    return vim.fn.matchfuzzy(cache, cmdarg)
end

vim.o.findfunc = "v:lua.RgFindFile"

vim.api.nvim_create_autocmd({ "DirChanged", "BufWritePost" }, {
    callback = function() cache = nil end,
})
