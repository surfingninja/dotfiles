-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')
vim.keymap.set('n', '<leader><CR>', ':luafile ~/.config/nvim/init.lua<CR>')
vim.keymap.set('n', '<leader>nm', ':NvimTreeFindFileToggle<CR>')
vim.keymap.set('n', '<leader>o', ':Oil<CR>')
vim.keymap.set('n', '<leader>pv', ':vsplit<CR>')

vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==")
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==")

vim.keymap.set("i", "<A-Down>", ":m .+1<CR>==gi")
vim.keymap.set("i", "<A-Up>", ":m .-2<CR>==gi")

vim.keymap.set("v", "<A-Down>", ":m >.+1<CR>==gi")
vim.keymap.set("v", "<A-Up>", ":m <.-2<CR>==gi")
