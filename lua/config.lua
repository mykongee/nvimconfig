print("loaded config.lua")
-- @todo - configure lsp for lua
-- Diagnostics 
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
})

vim.lsp.config('superhtml', {
	cmd = {'superhtml', 'lsp'},
	filetypes = {'html', 'htm'},
	root_markers = {'.git'}
})

vim.lsp.enable('superhtml')


vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local opts = { buffer = args.buf }
		vim.keymap.set('n', 'Z', vim.lsp.buf.hover, opts)
	end,
})
