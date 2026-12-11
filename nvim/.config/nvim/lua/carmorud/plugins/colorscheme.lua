return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function ()
        require("catppuccin").setup({
            flavour = "mocha",

            transparent_background = true,
            float = {
                transparent = true,
            },

            integrations = {
                cmp = true,
                gitsigns = true,
                nvimtree = true,
                notify = false,
                mini = {
                    enabled = true,
                    indentscope_color = "",
                },
            },
            custom_highlights = function(colors)
                return {
                    NvimTreeStatuslineNc = { fg = colors.surface1, bg = colors.none },
                }
            end,
        })

        vim.cmd("colorscheme catppuccin")
    
    end
}
