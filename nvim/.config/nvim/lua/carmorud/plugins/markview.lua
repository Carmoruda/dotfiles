
return {
    "OXY2DEV/markview.nvim",
    lazy = false,

    config = function()
        -- Disable automatic Markdown previews
        require("markview").setup({
            preview = {
                enable = false,
            },
            html = {
                enable = true,
            },
        })

        -- Set keymaps
        local keymap = vim.keymap

        keymap.set("n", "<leader>mp", "<cmd>Markview<CR>", { desc = "Toggle Markdown preview globally" })
        keymap.set("n", "<leader>ms", "<cmd>Markview splitToggle<CR>", { desc = "Toggle Markdown split view" })
    end,
}
