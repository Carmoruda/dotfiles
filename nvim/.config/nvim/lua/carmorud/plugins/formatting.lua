return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local conform = require("conform")

		-- Configure formatters for each filetype
		conform.setup({
			formatters_by_ft = {
				python = { "ruff_format" },
				lua = { "stylua" },

				sh = { "shfmt" },
				c = { "clang_format" },
				cpp = { "clang_format" },
				cs = { "csharpier" },
				java = { "google_java_format" },

				terraform = { "terraform_fmt" },
				["terraform-vars"] = { "terraform_fmt" },
				dockerfile = { "dockerfmt" },

				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },

				-- Default fallback for all filetypes
				["_"] = {
					lsp_format = "fallback",
				},
			},

			-- Automatically format files when saving
			format_on_save = {
				lsp_format = "fallback",
				timeout_ms = 3000,
			},
		})

		-- Set keymaps
		local keymap = vim.keymap

		keymap.set({ "n", "v" }, "<leader>cf", function()
			conform.format({
				lsp_format = "fallback",
				async = false,
				timeout_ms = 3000,
			})
		end, { desc = "Format file or selection" })
	end,
}
