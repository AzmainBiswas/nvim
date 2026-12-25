vim.opt.laststatus = 2 -- remove status line, just for test
vim.opt.cmdheight = 1
vim.opt.shortmess:remove("F")

vim.opt.scrolloff = 3
vim.opt.smoothscroll = true
vim.opt.confirm = true

-- vim.opt.autochdir = true
vim.opt.number = false
vim.opt.relativenumber = false
-- vim.opt.numberwidth = 4
-- vim.opt.textwidth = 80
vim.opt.cursorline = true
vim.opt.signcolumn = "yes:1" --left column
-- vim.opt.colorcolumn = "80"

vim.opt.autoread = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.smarttab = true
vim.opt.wrap = false -- one liner
vim.opt.showmatch = true
vim.opt.matchtime = 2

-- Undo and backup options
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.linebreak = true

-- for better search
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.complete = '.,w,b,u'
vim.opt.completeopt = 'menu,menuone,fuzzy,noinsert'
vim.opt.completeopt:append("popup")
-- Shorten the messaging delay in the command line so completion feels snappier
vim.opt.shortmess:append("c")
vim.opt.grepprg = "rg --vimgrep --smart-case"

-- Makes neovim and host OS clipboard play nicely with each other
vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus")

vim.opt.termguicolors = true
local border = { "┌", "─", "┐", "│", "┘", "─", "└", "│" }
vim.opt.winborder = border
vim.opt.pumborder = border
-- vim.opt.winborder = "none"
vim.opt.isfname:append("@-@")

vim.opt.title = true
vim.opt.titlestring = '%t%( %M%)%( (%{expand("%:~:h")})%)%a (nvim)'

vim.opt.path:append("**")

local ignore = vim.opt.wildignore
-- Version control and Node
ignore:append("**/.git/*")
ignore:append("**/node_modules/*")

-- Build outputs (Web, Rust, Java, etc.)
ignore:append("**/build/*")
ignore:append("**/dist/*")
ignore:append("**/target/*")
ignore:append("**/.next/*")

-- Python environments and caches
ignore:append("**/.venv/*")
ignore:append("**/.env/*")
ignore:append("**/env/*")
ignore:append("**/venv/*")
ignore:append("**/__pycache__/*")
ignore:append("*.pyc")

-- Other dependencies
ignore:append("**/vendor/*")

-- Binaries and compiled files
ignore:append("*.o,*.obj,*.class,*.dll,*.exe")

-- C# / .NET Build Artifacts (These get huge and are regenerated constantly)
ignore:append("**/bin/*")
ignore:append("**/obj/*")

-- Packages and Dependencies
ignore:append("**/packages/*") -- Local NuGet packages (common in older .NET Framework solutions)
ignore:append("*.nupkg")       -- Packaged NuGet files

-- IDE Caches and Local State
ignore:append("**/.vs/*")      -- Visual Studio local folder
ignore:append("**/.idea/*")    -- Rider/JetBrains cache (if you use it alongside Neovim)

-- Test Outputs
ignore:append("**/TestResults/*")

-- System and data files
ignore:append(".DS_Store")
ignore:append("*.log")

vim.opt.wildmode = "longest:full,full" -- Shows a menu and completes the longest common match
vim.opt.wildmenu = true                -- Enables the visual completion menu

-- netrw
-- disable netrw at the very start of your init.lua
-- vim.g.loaded_netrw = 1
-- vim.g.loaded_netrwPlugin = 1

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25

-- vim.opt.guicursor = "a:block" -- "n-v-c:block-Cursor,i-ci-ve:ver25-Cursor,r-cr:hor20-Cursor,o:hor50"
vim.opt.guicursor = "n-v-c:block-Cursor,i-ci-ve:hor20,r-cr:hor20-Cursor,o:hor50"

vim.opt.fileformats = { "unix", "dos" }
vim.opt.fileformat = "unix"

if vim.uv.os_uname().sysname == "Windows_NT" then
    if vim.fn.executable("pwsh.exe") == 1 then
        vim.opt.shell = "pwsh.exe"
    else
        vim.opt.shell = "powershell.exe"
    end
    local powershell_options = {
        "-NoLogo",
        "-NoProfile",
        "-ExecutionPolicy RemoteSigned",
        "-Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();",
        "$PSDefaultParameterValues['Out-File:Encoding']='utf8';",
    }

    vim.opt.shellcmdflag = table.concat(powershell_options, " ")
    vim.opt.shellpipe = "> %s 2>&1"
    vim.opt.shellquote = ""
    vim.opt.shellxquote = ""
end

vim.opt.background = "dark"
-- Source - https://stackoverflow.com/a
-- Posted by C. Khalifa
-- Retrieved 2026-01-16, License - CC BY-SA 4.0
if not vim.g.neovide then
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
    vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "none"})
    vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "none"})
end
