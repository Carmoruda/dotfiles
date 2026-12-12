return {
	"folke/which-key.nvim",
	event = "VeryLazy",

	init = function()
		vim.o.timeout = true
		vim.o.timeoutlen = 500
	end,

	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},

	opts = {
		spec = {
			{ "<leader>c", group = "Formatting" },
			{ "<leader>e", group = "Explorer" },
			{ "<leader>f", group = "Find" },
			{ "<leader>g", group = "Git" },
			{ "<leader>m", group = "Markdown" },
			{ "<leader>r", group = "Replace" },
			{ "<leader>s", group = "Splits" },
			{ "<leader>t", group = "Tabs" },
			{ "<leader>w", group = "Workspace" },
			{ "<leader>x", group = "Diagnosis" },
		},

		win = {
			height = { min = 10, max = 15 },
		},
	},
}
