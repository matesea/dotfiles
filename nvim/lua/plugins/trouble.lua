local function map(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { desc = desc })
end

return {
	{
		"folke/trouble.nvim",
		ft = FiletypeLSP,
		config = function()
			require("trouble").setup({
				modes = {
					lsp = { win = { position = "right" } },
				},
			})
            -- stylua: ignore start
            map('<leader>xx', '<cmd>Trouble diagnostics toggle<CR>', 'Diagnostics (Trouble)')
            map('<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<CR>', 'Buffer Diagnostics (Trouble)')
            map('<leader>xL', '<cmd>Trouble loclist toggle<CR>', 'Location List (Trouble)')
            map('<leader>xQ', '<cmd>Trouble qflist toggle<CR>', 'Quickfix List (Trouble)')
            map('gR', function()
                require('trouble').open('lsp_references')
            end, 'LSP References (Trouble)')
            map('<leader>xs', '<cmd>Trouble symbols toggle<CR>', 'Symbols (Trouble)')
            map('<leader>xS', '<cmd>Trouble lsp toggle<CR>', 'LSP references/definitions/... (Trouble)')
			-- stylua: ignore end

			map("[t", function()
				if package.loaded["trouble"] and require("trouble").is_open() then
					require("trouble").prev({ skip_groups = true, jump = true })
				else
					local ok, err = pcall(vim.cmd.cprev)
					if not ok then
						vim.notify(err, vim.log.levels.ERROR)
					end
				end
			end, "Previous Trouble/Quickfix Item")

			map("]t", function()
				if package.loaded["trouble"] and require("trouble").is_open() then
					require("trouble").next({ skip_groups = true, jump = true })
				else
					local ok, err = pcall(vim.cmd.cnext)
					if not ok then
						vim.notify(err, vim.log.levels.ERROR)
					end
				end
			end, "Next Trouble/Quickfix Item")
		end,
	},
}
