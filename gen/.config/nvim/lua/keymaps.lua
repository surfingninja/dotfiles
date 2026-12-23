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

vim.keymap.set("v", "<Tab>", ">gv", { desc = "Indent selection" })
vim.keymap.set("v", "<S-Tab>", "<gv", { desc = "Dedent selection" })

vim.keymap.set({ "n", "v" }, "<leader><M-f>", function()
    require("conform").format({ async = false, lsp_format = "fallback" })
end, { desc = "Format buffer or selection" })

vim.keymap.set("n", "<leader>cc", function()
  local file = vim.fn.expand("%")
  local output = vim.fn.expand("%:r")

  vim.cmd("write")

  local command = string.format(
    "gcc -Wall -Wextra -Wpedantic -std=c23 %s -o %s",
    vim.fn.shellescape(file),
    vim.fn.shellescape(output)
  )

  vim.cmd("!" .. command)
end, { desc = "Compile current C file" })

vim.keymap.set("n", "<leader>cr", function()
  local file = vim.fn.expand("%")
  local output = vim.fn.expand("%:r")

  vim.cmd("write")

  local compile_command = string.format(
    "gcc -Wall -Wextra -Wpedantic -std=c23 %s -o %s",
    vim.fn.shellescape(file),
    vim.fn.shellescape(output)
  )

  local result = vim.fn.system(compile_command)

  if vim.v.shell_error ~= 0 then
    vim.notify(result, vim.log.levels.ERROR)
    return
  end

  vim.cmd("split")
  vim.cmd("terminal " .. vim.fn.shellescape("./" .. output))
end, { desc = "Compile and run C file" })

local dap = require("dap")

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint,
  { desc = "Toggle breakpoint" })

vim.keymap.set("n", "<leader>dc", dap.continue,
  { desc = "Debug continue" })

vim.keymap.set("n", "<leader>di", dap.step_into,
  { desc = "Debug step into" })

vim.keymap.set("n", "<leader>do", dap.step_over,
  { desc = "Debug step over" })

vim.keymap.set("n", "<leader>dO", dap.step_out,
  { desc = "Debug step out" })

vim.keymap.set("n", "<leader>dt", dap.terminate,
  { desc = "Debug terminate" })

vim.keymap.set("n", "<leader>dr", dap.repl.toggle,
  { desc = "Toggle debug REPL" })

vim.keymap.set("n", "<leader>du", function()
  require("dapui").toggle()
end, { desc = "Toggle debug UI" })