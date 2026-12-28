return {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        local flat = { a = { fg = "#c0caf5" }, b = { fg = "#c0caf5" }, c = { fg = "#c0caf5" } }

        require("lualine").setup({
            options = {
                theme = {
                    normal = flat,
                    insert = flat,
                    visual = flat,
                    replace = flat,
                    command = flat,
                    inactive = flat,
                },
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
                globalstatus = true,
            },
            sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = {
                    { "branch", icon = "", padding = { left = 1, right = 1 } },
                },
                lualine_x = {},
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
            inactive_sections = {
                lualine_c = {},
                lualine_x = {},
            },
        })
    end,
}
