return {
	"kdheepak/lazygit.nvim",
	cmd = "LazyGit",

	dependencies = {
		"nvim-lua/plenary.nvim",
	},

	keys = {
		{ "<leader>gl", "<cmd>LazyGit<cr>", desc = "Open lazy git" },
	},

	config = function()
		-- Refresh nvim-tree after closing Lazygit
		vim.g.lazygit_on_exit_callback = function()
			if package.loaded["nvim-tree.api"] then
				require("nvim-tree.api").tree.reload()
			end
		end
	end,
}
