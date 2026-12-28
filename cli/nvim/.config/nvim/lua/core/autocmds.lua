-- floating preview border
local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
    opts = opts or {}
    opts.border = opts.border or "rounded"
    return orig_util_open_floating_preview(contents, syntax, opts, ...)
end

-- cursorline
vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "InsertLeave" }, {
    callback = function()
        vim.opt.cursorline = true
        vim.opt.cursorlineopt = "number"
    end,
})
vim.api.nvim_create_autocmd("InsertEnter", {
    callback = function()
        vim.opt.cursorline = true
        vim.opt.cursorlineopt = "both"
    end,
})

-- textwidth
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
    callback = function()
        vim.opt_local.textwidth = 80
        vim.opt_local.formatoptions:append("t")
        vim.opt_local.smartindent = false
    end,
})

-- open dashboard on directory
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        if vim.fn.argc() == 1 then
            local arg = vim.fn.argv(0)
            if vim.fn.isdirectory(arg) == 1 then
                vim.defer_fn(function()
                    pcall(vim.api.nvim_buf_delete, 0, { force = true })
                    require("snacks").dashboard.open()
                end, 10)
            end
        end
    end,
})

-- yank highlight
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking text",
    group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
    callback = function() vim.hl.hl_op() end,
})

-- keep popups, bars, and floats blending with kitty's background
local function clear_bg(name)
    local hl = vim.api.nvim_get_hl(0, { name = name })
    if hl.link then
        return
    end
    hl.bg, hl.ctermbg = nil, nil
    vim.api.nvim_set_hl(0, name, hl)
end

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        for _, name in ipairs({
            "Normal", "NormalNC", "NormalFloat", "FloatBorder", "FloatTitle", "FloatFooter",
            "Pmenu", "PmenuSbar", "SignColumn", "StatusLine", "StatusLineNC", "TabLine",
            "TabLineFill", "WinBar", "WinBarNC", "WinSeparator",
            "SnacksNormal", "SnacksBorder", "SnacksBackdrop",
        }) do
            clear_bg(name)
        end
        vim.diagnostic.config({ signs = false, virtual_text = true })
    end,
})
