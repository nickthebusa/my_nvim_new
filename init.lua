vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.wrap = false
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.swapfile = false
vim.o.signcolumn = "yes"
vim.o.winborder = "rounded"
vim.o.updatetime = 500

vim.g.mapleader = " "

local map = vim.keymap.set

require("config.lazy")

-- KEYMAPS
-- language format
map("n", "<leader>lf", function()
	vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })

-- move buffers
map('n', '<C-Left>',  '<C-w>h', { desc = 'Move to left split' })
map('n', '<C-Down>',  '<C-w>j', { desc = 'Move to below split' })
map('n', '<C-Up>',    '<C-w>k', { desc = 'Move to above split' })
map('n', '<C-Right>', '<C-w>l', { desc = 'Move to right split' })

-- line diagnostic
map('n', '<leader>ld', vim.diagnostic.open_float, { desc = 'Line diagnostics' })

-- remap for Visual BLock (windows issue)
map('n', '<C-b>', '<C-v>', { noremap = true, silent = true })

-- add runtime for lua (removes vim global warning)
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
      },
    },
  },
})

-- move between buffers
vim.keymap.set('n', '<C-h>', '<C-w>h', { noremap = true, silent = true })
vim.keymap.set('n', '<C-l>', '<C-w>l', { noremap = true, silent = true })
vim.keymap.set('n', '<C-j>', '<C-w>j', { noremap = true, silent = true })
vim.keymap.set('n', '<C-k>', '<C-w>k', { noremap = true, silent = true })

-- Nvim DAP
map("n", "<Leader>dl", "<cmd>lua require'dap'.step_into()<CR>", { desc = "Debugger step into" })
map("n", "<Leader>dj", "<cmd>lua require'dap'.step_over()<CR>", { desc = "Debugger step over" })
map("n", "<Leader>dk", "<cmd>lua require'dap'.step_out()<CR>", { desc = "Debugger step out" })
map("n", "<Leader>dc", "<cmd>lua require'dap'.continue()<CR>", { desc = "Debugger continue" })
map("n", "<Leader>db", "<cmd>lua require'dap'.toggle_breakpoint()<CR>", { desc = "Debugger toggle breakpoint" })
map(
	"n",
	"<Leader>dd",
	"<cmd>lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>",
	{ desc = "Debugger set conditional breakpoint" }
)
map("n", "<Leader>de", "<cmd>lua require'dap'.terminate()<CR>", { desc = "Debugger reset" })
map("n", "<Leader>dr", "<cmd>lua require'dap'.run_last()<CR>", { desc = "Debugger run last" })

map("n", "<Leader>du", "<cmd>lua require'dapui'.toggle()<CR>", { desc = "Toggle debugger UI" })

-- rustaceanvim
map("n", "<Leader>dt", "<cmd>lua vim.cmd('RustLsp testables')<CR>", { desc = "Debugger testables" })
