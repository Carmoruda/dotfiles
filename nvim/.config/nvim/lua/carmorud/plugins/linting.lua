return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local lint = require("lint")

		-- Configure linters for each filetype
		lint.linters_by_ft = {
			sh = { "shellcheck" }, -- Bash / shell scripts
			dockerfile = { "hadolint" }, -- Dockerfiles
			terraform = { "tflint" }, -- Terraform
		}

		-- Run linting automatically when entering or saving a buffer
		local lint_group = vim.api.nvim_create_augroup("Linting", {
			clear = true,
		})

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost" }, {
			group = lint_group,
			callback = function()
				lint.try_lint()
			end,
		})

		-- Set keymaps
		local keymap = vim.keymap

		keymap.set("n", "<leader>ll", function()
			lint.try_lint()
		end, {
			desc = "Lint current file",
		})
	end,
}
