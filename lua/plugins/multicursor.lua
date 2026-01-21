-- 多光标
return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
    lazy = true,
    event = "BufReadPost",
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()

		local set = vim.keymap.set

		-- Add or skip cursor above/below the main cursor.
		set({ "n", "x" }, "<leader>d<up>", function()
			mc.lineAddCursor(-1)
		end, { desc = "[MultiCur] Add Cursor Above" })
		set({ "n", "x" }, "<leader>d<down>", function()
			mc.lineAddCursor(1)
		end, { desc = "[MultiCur] Add Cursor Below" })
		-- set({ "n", "x" }, "<leader><up>", function()
		-- 	mc.lineSkipCursor(-1)
		-- end)
		-- set({ "n", "x" }, "<leader><down>", function()
		-- 	mc.lineSkipCursor(1)
		-- end)

		-- Add or skip adding a new cursor by matching word/selection
		set({ "n", "x" }, "<leader>dn", function()
			mc.matchAddCursor(1)
		end, { desc = "[MultiCur] Move to Next Cursor" })
		set({ "n", "x" }, "<leader>ss", function()
			mc.matchSkipCursor(1)
		end, { desc = "[MultiCur] Skip to Next Context" })
		set({ "n", "x" }, "<leader>dN", function()
			mc.matchAddCursor(-1)
		end, { desc = "[MultiCur] Move to Pre Cursor" })
		set({ "n", "x" }, "<leader>sS", function()
			mc.matchSkipCursor(-1)
		end, { desc = "[MultiCur] Skip to Pre Context" })

		-- Add and remove cursors with control + left click.
		set("n", "<c-leftmouse>", mc.handleMouse)
		set("n", "<c-leftdrag>", mc.handleMouseDrag)
		set("n", "<c-leftrelease>", mc.handleMouseRelease)

		-- Disable and enable cursors.
		set({ "n", "x" }, "<c-q>", mc.toggleCursor)

		-- Mappings defined in a keymap layer only apply when there are
		-- multiple cursors. This lets you have overlapping mappings.
		mc.addKeymapLayer(function(layerSet)
			-- Select a different cursor as the main one.
			layerSet({ "n", "x" }, "<left>", mc.prevCursor)
			layerSet({ "n", "x" }, "<right>", mc.nextCursor)

			-- Delete the main cursor.
			layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor)

			-- Enable and clear cursors using escape.
			layerSet("n", "<esc>", function()
				if not mc.cursorsEnabled() then
					mc.enableCursors()
				else
					mc.clearCursors()
				end
			end)
		end)

		-- Customize how cursors look.
		local hl = vim.api.nvim_set_hl
		hl(0, "MultiCursorCursor", { reverse = true })
		hl(0, "MultiCursorVisual", { link = "Visual" })
		hl(0, "MultiCursorSign", { link = "SignColumn" })
		hl(0, "MultiCursorMatchPreview", { link = "Search" })
		hl(0, "MultiCursorDisabledCursor", { reverse = true })
		hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
		hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
	end,
}
