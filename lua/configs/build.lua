vim.o.exrc = true

-- Runs :make with 'makeprg', or with vim.g.project_build if .nvim.lua defines it
-- (a string or a function returning a string)
local function build()
    local cmd = vim.g.project_build
    if type(cmd) == "function" then
        cmd = cmd()
    end
    if type(cmd) == "string" and cmd ~= "" then
        vim.o.makeprg = cmd
    end

    vim.cmd("silent wa")
    vim.cmd("make!")
    vim.cmd("botright cwindow")
end

-- Ask for a new build command, then build with it
local function prompt_build()
    local input = vim.fn.input({
        prompt     = "🛠️ Compile command: ",
        default    = vim.o.makeprg,
        completion = "shellcmdline",
    })
    if input == "" then return end

    vim.g.project_build = nil
    vim.o.makeprg = input
    build()
end

vim.api.nvim_create_user_command("Build", build, { force = true })
vim.api.nvim_create_user_command("BuildPrompt", prompt_build, { force = true })
vim.keymap.set("n", "<M-b>", build, { desc = "Build project with :make" })
