return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",

    config = function()
        local treesitter = require("nvim-treesitter")

        treesitter.setup()
        treesitter.install({
            "arduino",
            "bash",
            "bibtex",
            "c",
            "cmake",
            "cpp",
            "c_sharp",
            "css",
            "csv",
            "cuda",
            "dockerfile",
            "git_config",
            "git_rebase",
            "gitattributes",
            "gitcommit",
            "gitignore",
            "graphql",
            "html",
            "java",
            "javascript",
            "json",
            "latex",
            "lua",
            "markdown",
            "markdown_inline",
            "mermaid",
            "puppet",
            "python",
            "regex",
            "rust",
            "sql",
            "svelte",
            "terraform",
            "tsx",
            "typescript",
            "vim",
            "yaml",
            "zsh",
        })

        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                -- Enable highlighting and disable regex syntax
                local ok = pcall(vim.treesitter.start)
                -- Enable treesitter indentation only if a parser was found
                if ok then
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
