
return {
    -- Install and configure LSP servers
    {
        "mason-org/mason-lspconfig.nvim",

        dependencies = {
            {
                "mason-org/mason.nvim",
                opts = {
                    ui = {
                        icons = {
                            package_installed = "✓",
                            package_pending = "➜",
                            package_uninstalled = "✗",
                        },
                    },
                },
            },
            "neovim/nvim-lspconfig",
        },

        opts = {
            ensure_installed = {
                "basedpyright", -- Python
                "ruff",         -- Python linting and formatting
                "bashls",       -- Bash
                "clangd",       -- C / C++
                "csharp_ls",    -- C#
                "java_language_server", -- Java
                "ansiblels",    -- Ansible
                "terraformls",  -- Terraform
                "dockerls",     -- Dockerfiles
                "docker_compose_language_service", -- Docker Compose
                "lua_ls",       -- Lua
                "html",         -- HTML
                "vtsls",        -- JavaScript / TypeScript
                "jsonls",       -- JSON
                "yamlls",       -- YAML
                "cssls",        -- CSS / SCSS
                "eslint",       -- JavaScript / TypeScript linting
            },
        },
    },

    -- Install formatters and linters
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",

        dependencies = {
            "mason-org/mason.nvim",
        },

        opts = {
            ensure_installed = {
                -- Formatters
                "stylua",             -- Lua
                "shfmt",              -- Bash
                "clang-format",       -- C / C++
                "csharpier",          -- C#
                "google-java-format", -- Java
                "prettier",           -- HTML / JS / JSON / YAML / CSS
                "dockerfmt",          -- Dockerfiles

                -- Linters
                "shellcheck",         -- Bash
                "ansible-lint",       -- Ansible
                "hadolint",           -- Dockerfiles
                "tflint",             -- Terraform
                "stylelint",          -- CSS / SCSS
            },
        },
    },
}

