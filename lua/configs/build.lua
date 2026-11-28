vim.o.exrc = true

local default_compile_cmd = nil
local current_job = nil

-- Global async runner accessible anywhere
local function execute_async_build(cmd)
    if current_job then
        vim.fn.jobstop(current_job)
        current_job = nil
    end

    vim.cmd("silent wa")
    vim.notify("⚒ Building: " .. cmd, vim.log.levels.INFO)

    local output_lines = {}
    local efm = vim.bo.errorformat ~= "" and vim.bo.errorformat or vim.o.errorformat

    local function on_output(_, data)
        if not data then return end
        for _, line in ipairs(data) do
            line = line:gsub("\r", "")
            if line ~= "" then
                table.insert(output_lines, line)
            end
        end
    end

    current_job = vim.fn.jobstart(cmd, {
        stdout_buffered = true,
        stderr_buffered = true,
        on_stdout = on_output,
        on_stderr = on_output,
        on_exit = function(_, exit_code)
            current_job = nil

            vim.fn.setqflist({}, " ", {
                title = cmd,
                lines = output_lines,
                efm = efm,
            })

            if exit_code == 0 then
                vim.cmd("cclose")
                vim.notify("✔ Build succeeded", vim.log.levels.INFO)
            else
                vim.cmd("cwindow")
                vim.notify("✖ Build failed (exit code " .. exit_code .. ")", vim.log.levels.ERROR)
            end
        end,
    })
end

local function smart_build()
    -- 1. Check if .nvim.lua defined a project recipe (string or function returning a string)
    local proj_cmd = vim.g.project_build
    if type(proj_cmd) == "function" then
        proj_cmd = proj_cmd()
    end

    if type(proj_cmd) == "string" and proj_cmd ~= "" then
        execute_async_build(proj_cmd)
        return
    end

    -- 2. Fallback: Prompt for a command if none is cached for this session
    if not default_compile_cmd then
        local input = vim.fn.input({
            prompt       = "⚒  Compile command: ",
            default      = vim.o.makeprg,
            completion   = "shellcmdline",
            cancelreturn = "",
        })
        if input == "" then return end
        default_compile_cmd = input
    end

    execute_async_build(default_compile_cmd)
end

local function prompt_build()
    vim.g.project_build = nil
    default_compile_cmd = nil
    smart_build()
end

vim.api.nvim_create_user_command("Build", smart_build, { force = true })
vim.api.nvim_create_user_command("BuildPrompt", prompt_build, { force = true })
vim.keymap.set("n", "<M-b>", smart_build, { desc = "Build project asynchronously" })
