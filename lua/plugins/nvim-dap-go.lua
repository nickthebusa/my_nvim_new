return {
	"leoluz/nvim-dap-go",
	config = function()
		local is_windows = vim.loop.os_uname().version:match("Windows")
		local dlv_path = is_windows and "dlv.cmd" or "dlv"
		require("dap-go").setup({
			delve = {
				path = dlv_path,
			},
		})
	end,
}
