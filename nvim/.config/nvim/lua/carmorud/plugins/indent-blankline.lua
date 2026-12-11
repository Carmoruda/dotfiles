return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPre", "BufNewFile" },

    opts = function()
        local hooks = require("ibl.hooks")

        -- Make the active scope visible using the Catppuccin theme
        hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
            local colors = require("catppuccin.palettes").get_palette("mocha")

            vim.api.nvim_set_hl(0, "IblScope", {
                fg = colors.overlay0,
            })
        end)

        return {
            indent = {
                char = "│",
            },

            scope = {
                enabled = true,
                show_start = true,
                show_end = false,
                injected_languages = true,
            },

            exclude = {
                filetypes = {
                    "help",
                    "lazy",
                    "NvimTree",
                    "dashboard",
                    "alpha",
                    "neo-tree",
                },
                buftypes = {
                    "terminal",
                    "nofile",
                    "quickfix",
                },
            },
        }
    end,
}
