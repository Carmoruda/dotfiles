return {
    "windwp/nvim-autopairs",
    event = { "InsertEnter" },

    dependencies = {
        "hrsh7th/nvim-cmp",
    },

    config = function()
        local autopairs = require("nvim-autopairs")
        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        local cmp = require("cmp")

        autopairs.setup({
            check_ts = true, -- enable treesitter
            ts_config = {
                lua = { "string" },                 -- Don't insert pairs inside Lua treesitter nodes
                javascript = { "template_string" }, -- Don't insert pairs inside JavaScript template strings
                java = false,                       -- Disable treesitter checking for java
            },
        })

        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
}
