return {
    "catppuccin/nvim",
    priority = 1000,
    config = function ()

        require("catppuccin").setup({
            flavour = "mocha",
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
            highlight_overrides = {
                mocha = function(mocha)
                    return {
                        NvimTreeNormal = { bg = mocha.none },
                    }
            end,
    },
        })

        vim.cmd("colorscheme catppuccin-nvim")
    end
}
