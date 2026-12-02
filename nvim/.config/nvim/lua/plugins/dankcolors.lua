return {
	{
		"RRethy/base16-nvim",
		priority = 1000,
		config = function()
			require('base16-colorscheme').setup({
				base00 = '#191114',
				base01 = '#191114',
				base02 = '#2e2e2e',
				base03 = '#2e2e2e',
				base04 = '#1a1a1a',
				base05 = '#1a1a1a',
				base06 = '#1a1a1a',
				base07 = '#1a1a1a',
				base08 = '#a53e20',
				base09 = '#a53e20',
				base0A = '#a3517a',
				base0B = '#138c2c',
				base0C = '#ff595e',
				base0D = '#a3517a',
				base0E = '#ff3fc4',
				base0F = '#ff3fc4',
			})

			vim.api.nvim_set_hl(0, 'Visual', {
				bg = '#2e2e2e',
				fg = '#1a1a1a',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Statusline', {
				bg = '#a3517a',
				fg = '#191114',
			})
			vim.api.nvim_set_hl(0, 'LineNr', { fg = '#2e2e2e' })
			vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#ff595e', bold = true })

			vim.api.nvim_set_hl(0, 'Statement', {
				fg = '#ff3fc4',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Keyword', { link = 'Statement' })
			vim.api.nvim_set_hl(0, 'Repeat', { link = 'Statement' })
			vim.api.nvim_set_hl(0, 'Conditional', { link = 'Statement' })

			vim.api.nvim_set_hl(0, 'Function', {
				fg = '#a3517a',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Macro', {
				fg = '#a3517a',
				italic = true
			})
			vim.api.nvim_set_hl(0, '@function.macro', { link = 'Macro' })

			vim.api.nvim_set_hl(0, 'Type', {
				fg = '#ff595e',
				bold = true,
				italic = true
			})
			vim.api.nvim_set_hl(0, 'Structure', { link = 'Type' })

			vim.api.nvim_set_hl(0, 'String', {
				fg = '#138c2c',
				italic = true
			})

			vim.api.nvim_set_hl(0, 'Operator', { fg = '#1a1a1a' })
			vim.api.nvim_set_hl(0, 'Delimiter', { fg = '#1a1a1a' })
			vim.api.nvim_set_hl(0, '@punctuation.bracket', { link = 'Delimiter' })
			vim.api.nvim_set_hl(0, '@punctuation.delimiter', { link = 'Delimiter' })

			vim.api.nvim_set_hl(0, 'Comment', {
				fg = '#2e2e2e',
				italic = true
			})

			local current_file_path = vim.fn.stdpath("config") .. "/lua/plugins/dankcolors.lua"
			if not _G._matugen_theme_watcher then
				local uv = vim.uv or vim.loop
				_G._matugen_theme_watcher = uv.new_fs_event()
				_G._matugen_theme_watcher:start(current_file_path, {}, vim.schedule_wrap(function()
					local new_spec = dofile(current_file_path)
					if new_spec and new_spec[1] and new_spec[1].config then
						new_spec[1].config()
						print("Theme reload")
					end
				end))
			end
		end
	}
}
