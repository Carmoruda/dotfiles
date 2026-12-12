return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local gs = require("gitsigns")
		gs.setup()

		-- Set keymaps
		local keymap = vim.keymap

		-- Navigation
		keymap.set("n", "]g", function()
			gs.nav_hunk("next")
		end, { desc = "Next Git hunk" })
		keymap.set("n", "[g", function()
			gs.nav_hunk("prev")
		end, { desc = "Previous Git hunk" })

		-- Stage and reset hunks
		keymap.set("n", "<leader>gs", gs.stage_hunk, { desc = "Stage hunk" })
		keymap.set("n", "<leader>gr", gs.reset_hunk, { desc = "Reset hunk" })

		keymap.set("v", "<leader>gs", function()
			gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Stage selected hunk" })

		keymap.set("v", "<leader>gr", function()
			gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Reset selected hunk" })

		-- Buffer actions
		keymap.set("n", "<leader>gS", gs.stage_buffer, { desc = "Stage buffer" })
		keymap.set("n", "<leader>gR", gs.reset_buffer, { desc = "Reset buffer" })
		keymap.set("n", "<leader>gp", gs.preview_hunk, { desc = "Preview hunk" })

		-- Git blame
		keymap.set("n", "<leader>gb", function()
			gs.blame_line({ full = true })
		end, { desc = "Blame current line" })

		keymap.set("n", "<leader>gB", gs.toggle_current_line_blame, { desc = "Toggle line blame" })

		-- Diff
		keymap.set("n", "<leader>gd", gs.diffthis, { desc = "Diff current file" })
		keymap.set("n", "<leader>gD", function()
			gs.diffthis("~")
		end, { desc = "Diff against previous revision" })

		-- Text objects
		keymap.set({ "o", "x" }, "ih", "<cmd>Gitsigns select_hunk<CR>", {
			desc = "Select Git hunk",
		})
	end,
}
