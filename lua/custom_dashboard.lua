local api = vim.api
local fn = vim.fn

-- Function to get subdirectories inside ~/laravel
local function get_laravel_subdirs()
    local dirs = {}
    local laravel_path = fn.expand("~/laravel")
    local handle = io.popen('find "' .. laravel_path .. '" -mindepth 1 -maxdepth 1 -type d 2>/dev/null')
    if handle then
        for line in handle:lines() do
            table.insert(dirs, line)
        end
        handle:close()
    end
    return dirs
end

-- Render the dashboard
local function render_dashboard()
    local dashboard_dirs = get_laravel_subdirs()
    local buf = api.nvim_create_buf(false, true)
    api.nvim_set_current_buf(buf)

    api.nvim_buf_set_option(buf, 'buftype', 'nofile')
    api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')
    api.nvim_buf_set_option(buf, 'swapfile', false)

    local header = {
        '      ███████╗███████╗██████╗ ██████╗ ███████╗██╗   ██╗ ██████╗ ',
        '      ██╔════╝██╔════╝██╔══██╗██╔══██╗██╔════╝██║   ██║██╔════╝ ',
        '      █████╗  █████╗  ██████╔╝██████╔╝█████╗  ██║   ██║╚█████╗  ',
        '      ██╔══╝  ██╔══╝  ██╔══██╗██╔══██╗██╔══╝  ██║   ██║ ╚═══██╗ ',
        '      ██║     ███████╗██║  ██║██║  ██║███████╗╚██████╔╝██████╔╝ ',
        '      ╚═╝     ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═════╝  ',
        '      '
    }

    local left_col = { "Directories:", "" }
    for i, path in ipairs(dashboard_dirs) do
        table.insert(left_col, string.format("  [%d] %s", i, fn.fnamemodify(path, ":~")))
        table.insert(left_col, "")
    end

    local right_col = {
        "Actions:",
        "",
        "  [n] New File",
        "",
        "  [f] Find File",
        "",
        "  [q] Quit",
        "",
    }

    local max_lines = math.max(#left_col, #right_col)
    local function merge_columns(left, right, pad)
        local lines = {}
        for i = 1, max_lines do
            local l = left[i] or ""
            local r = right[i] or ""
            table.insert(lines, string.format("%-" .. pad .. "s%s", l, r))
        end
        return lines
    end

    local body = merge_columns(left_col, right_col, 50)

    local function pad_lines(lines, pad_top, pad_left)
        local padded = {}
        for _ = 1, pad_top do table.insert(padded, "") end
        for _, line in ipairs(lines) do
            table.insert(padded, string.rep(" ", pad_left) .. line)
        end
        return padded
    end

    local total_height = #header + #body + 2
    local pad_top = math.floor((vim.o.lines - total_height) / 2)
    local pad_left = math.floor((vim.o.columns - 80) / 2)

    local dashboard_lines = {}
    vim.list_extend(dashboard_lines, pad_lines(header, pad_top, pad_left))
    vim.list_extend(dashboard_lines, pad_lines(body, 1, pad_left))

    api.nvim_buf_set_lines(buf, 0, -1, false, dashboard_lines)
    api.nvim_buf_set_option(buf, 'modifiable', false)

    api.nvim_buf_set_keymap(buf, 'n', 'n', ':enew<CR>', { noremap = true, silent = true })
    api.nvim_buf_set_keymap(buf, 'n', 'f', ":Telescope find_files<CR>", { noremap = true, silent = true })
    api.nvim_buf_set_keymap(buf, 'n', 'q', ':q<CR>', { noremap = true, silent = true })

    for i, path in ipairs(dashboard_dirs) do
        api.nvim_buf_set_keymap(buf, 'n', tostring(i), string.format(":cd %s | e .<CR>", path), { noremap = true, silent = true })
    end

    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = 'no'
    vim.opt_local.cursorline = false
    vim.bo.readonly = true
end

-- Auto launch dashboard only when no file is opened
if fn.argc() == 0 then
    vim.schedule(render_dashboard)
end

-- Register :Dashboard command
vim.api.nvim_create_user_command("Dashboard", function()
    render_dashboard()
end, {})

