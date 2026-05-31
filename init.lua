vim.g.mapleader = ' '
vim.g.maplocalleader = ','

vim.keymap.set('n', '<Leader>o', '<Cmd>edit $MYVIMRC | lcd %:h<CR>')
vim.keymap.set('n', '<Leader>u', 'nohlsearch')

vim.o.number = true
vim.o.relativenumber = true
vim.o.foldmethod = 'marker'

vim.cmd [[autocmd FileType lua,vbs,vba setlocal ts=2 sw=2 et]]
vim.cmd [[autocmd FileType c,ps1 setlocal ts=4 sw=4 et]]

local enter_workspace = function(path)-- {{{
  --Path to directory to enter
  local dirpath = ''
  if vim.fn.filereadable(path) == 1 then
    dirpath = vim.fn.fnamemodify(path, ':p:h')
    vim.cmd.edit(path)
  elseif vim.fn.isdirectory(path) == 1 then
    dirpath = path
  else
    vim.notify('Target is neither a file nor directory', vim.log.levels.ERROR)
  end
  if vim.uv.chdir(dirpath) == 0 then
    vim.notify('Successfully changed directory to '..dirpath)
  else
    vim.notify('Failed to change directory', vim.log.levels.ERROR)
  end
end
vim.keymap.set('n', '<Leader>o', function() enter_workspace(vim.env.MYVIMRC) end)
-- }}}
-- vim.pack {{{
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      vim.cmd 'TSUpdate'
    end
  end,
})

vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  "https://github.com/nvim-mini/mini.nvim",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  "https://github.com/vimwiki/vimwiki",
})
-- }}}
require('catppuccin').setup({-- {{{
  flavour = 'mocha',
  dim_inactive = { enabled = true, percentage = 0.1 },
})
vim.cmd.colorscheme 'catppuccin'
-- }}}
-- mini.nvim (no mini.deps) {{{
require('mini.pick').setup()
require('mini.files').setup()
require('mini.statusline').setup()
vim.keymap.set('n', '<leader>fb', require('mini.pick').builtin.buffers)
vim.keymap.set('n', '<leader>fe', require('mini.files').open)
vim.keymap.set('n', '<leader>ff', require('mini.pick').builtin.files)
vim.keymap.set('n', '<leader>fg', require('mini.pick').builtin.grep_live)
vim.keymap.set('n', '<leader>fh', require('mini.pick').builtin.help)
-- }}}
vim.g.vimwiki_list = {
  { path = vim.env.MY_DEFAULT_VIMWIKI, syntax = 'markdown', ext = '.md' },
}
