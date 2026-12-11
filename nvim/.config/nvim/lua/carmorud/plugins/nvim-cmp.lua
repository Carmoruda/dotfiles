return {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",

    dependencies = {
        "hrsh7th/cmp-buffer",           -- Autocompletion source for words in open buffers
        "hrsh7th/cmp-path",             -- Autocompletion source for filesystem paths
        "hrsh7th/cmp-nvim-lsp",         -- Autocompletion source for language server suggestions
        {
	        "L3MON4D3/LuaSnip",         -- Snippet engine for creating and expanding code snippets
	        version = "v2.*",
	        build = "make install_jsregexp"
        },
        "saadparwaiz1/cmp_luasnip",     -- Integrates LuaSnip snippets with nvim-cmp
        "rafamadriz/friendly-snippets", -- Collection of predifined snippets
        "onsails/lspkind.nvim",         -- Adds VSCode style icons to completion suggestions

    },

    config = function()
        local cmp = require("cmp")
        local luasnip = require("luasnip")
        local lspkind = require("lspkind")

        -- Load VSCode style snippets from installed plugins
        require("luasnip.loaders.from_vscode").lazy_load()

        cmp.setup({
            completion = {
                completeopt = "menu,menuone,preview,noselect",
            },

            -- Configure how nvim-cmp interacts with snippet engine
            snippet = {
                expand = function(args)
                    luasnip.lsp_expand(args.body)
                end,
            },

            mapping = cmp.mapping.preset.insert({
                ["<C-k>"] = cmp.mapping.select_prev_item(),         -- Select previous suggestion
                ["<C-j>"] = cmp.mapping.select_next_item(),         -- Select next suggestion
                ["<C-b>"] = cmp.mapping.scroll_docs(-4),            -- Scroll documentation up
                ["<C-f>"] = cmp.mapping.scroll_docs(4),             -- Scroll documentation down
                ["<C-Space>"] = cmp.mapping.complete(),             -- Show completion suggestions
                ["<C-e>"] = cmp.mapping.abort(),                    -- Close completion window
                ["<CR>"] = cmp.mapping.confirm({ select = false }), -- Confirm selected suggestion
            }),

            -- Sources for autocompletion
            sources = cmp.config.sources({
                { name = "nvim_lsp" },  -- Completion suggestions from LSP servers
                { name = "luasnip" },   -- Code snippets from LuaSnip
                { name = "buffer" },    -- Words from current buffer
                { name = "path" },      -- File system paths
            }),

            -- Configure lspkind for vs-code like pictograms in completion menu
            formatting = {
                format = lspkind.cmp_format({
                    maxwidth = 50,
                    ellipsis_char = "...",
                }),
            },
        })
    end,
}
