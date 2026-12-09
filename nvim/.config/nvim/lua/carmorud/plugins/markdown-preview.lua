return {
    "iamcco/markdown-preview.nvim",

    ft = { "markdown" },

    cmd = {
        "MarkdownPreview",
        "MarkdownPreviewStop",
        "MarkdownPreviewToggle",
    },

    build = function()
        require("lazy").load({
            plugins = { "markdown-preview.nvim" },
        })
        vim.fn["mkdp#util#install"]()
    end,

    init = function()
        vim.g.mkdp_filetypes = { "markdown" }
        vim.g.mkdp_auto_close = 1
        vim.g.mkdp_echo_preview_url = 1
    end,

    config = function()
        -- Set keymaps
        local keymap = vim.keymap

        keymap.set("n", "<leader>mb", "<cmd>MarkdownPreviewToggle<CR>", {
            desc = "Toggle Markdown preview in browser",
        })
    end,
}


