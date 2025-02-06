function ColorMyPencils(color) --thanks for the function name Prime...
	color = color or "rose-pine"
	vim.cmd.colorscheme(color)

    --This makes background transparent. 
	--vim.api.nvim_set_hl(0,"Normal",{bg = "none"})
	--vim.api.nvim_set_hl(0,"NormalFloat",{bg = "none"})
end

ColorMyPencils()
