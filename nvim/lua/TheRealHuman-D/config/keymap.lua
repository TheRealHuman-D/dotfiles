local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Exit mode
vim.keymap.set("n", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit command mode" })
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit command mode" })

-- Move to window
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move focus to the top window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move focus to the bottom window" })

-- Open nerwtree
vim.keymap.set("n", "<leader>pv", "<CMD>Oil<CR>")

-- Move line up or down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move lines down in visual selection" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move lines up in visual selection" })

-- Join curent line with below line but keep cursor at current position
vim.keymap.set("n", "J", "mzJ`z")

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Move up in buffer with cursor centered" })

-- Move and keep cursor at column
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Set key binding for moving buffer lelf/right
vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

-- Set key bindding for paste in clipboard
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set("v", "p", '"_dp', opts)

-- Delete not copy to clipboard
vim.keymap.set({ "n" }, "<leader>d", [["_dd]])
vim.keymap.set({ "v" }, "<leader>d", [["_d]])

-- Set key binding for outer insert mode
vim.keymap.set("i", "<C-c>", "<Esc>")

-- Set key binding for clear highlight search
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear highlight search", silent = true })

-- Set key binding for Q in normal mode
vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "x", '"_x', opts)

-- Replace word
vim.keymap.set(
	"n",
	"<leader>s",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ desc = "Replace word cursor is on globally" }
)

-- Set file to executable
vim.keymap.set("n", "<leader>cx", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Make file executable" })

-- Highlight copy
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yaking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Key binding for tab
vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" })
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to prev tab" })
vim.keymap.set("n", "<leader>tf", "<cmd>tab new %<CR>", { desc = "Open new tab in current window" })

-- Split window
vim.keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make split equal size" })
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- Get file path
vim.keymap.set("n", "<leader>fp", function()
	local filePath = vim.fn.expand("%:~")
	vim.fn.setreg("+", filePath)
	print("Copied to clipboard " .. filePath)
end, { desc = " Copy file path to clipboard" })

-- Open lazy toggle
vim.keymap.set("n", "<leader>lz", "<cmd>Lazy<CR>", { desc = "Show Lazy Toggle" })

-- Back to last buffer
vim.keymap.set("n", "<leader>bb", "<cmd>e#<CR>", { desc = "Back To Last Buffer" })

-- Jump to diagnostic
vim.keymap.set("n", "<leader>ne", function()
	vim.diagnostic.jump({ count = 1, float = true })
end)
vim.keymap.set("n", "<leader>pe", function()
	vim.diagnostic.jump({ count = -1, float = true })
end)

-- Copy error text in diagnostics
vim.keymap.set("n", "<leader>ce", function()
	local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line(".") - 1 })
	if #diagnostics > 0 then
		local message = diagnostics[1].message
		vim.fn.setreg("+", message)
		print("Diagnostic: " .. message)
	else
		print("No diagnostic at cursor")
	end
end, { noremap = true, silent = true })
