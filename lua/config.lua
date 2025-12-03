-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.termguicolors = true

-- OR setup with some options
require("nvim-tree").setup({
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    width = 30,
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = true,
  },
})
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

vim.lsp.config('biome', {
	cmd = {'biome', 'lsp'},
	filetypes = { "astro", "css", "graphql", "html", "js", "javascript", "javascriptreact", "json", "jsonc", "svelte", "typescript", "typescript.tsx", "typescriptreact", "vue" },
	workspace_required = true,
})
vim.lsp.enable('biome')

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local opts = { buffer = args.buf }
		vim.keymap.set('n', 'Z', vim.lsp.buf.hover, opts)
	end,
})
