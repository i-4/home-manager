local map = vim.keymap.set
local opts = { noremap = true, silent = true }

local function set_keymaps()
  map("n", "<C-j>", "10j", opts)
  map("n", "<C-k>", "10k", opts)
end

set_keymaps()

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = set_keymaps,
})

-- move window
map("n", "<Leader>j", "<C-w>j", opts)
map("n", "<Leader>k", "<C-w>k", opts)
map("n", "<Leader>l", "<C-w>l", opts)
map("n", "<Leader>h", "<C-w>h", opts)

-- resize window
map("n", "<C-Up>", "<cmd>resize +2<CR>", opts)
map("n", "<C-Down>", "<cmd>resize -2<CR>", opts)
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", opts)
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts)

map("i", "jj", "<Esc>", opts)
map("v", "nk", "<Esc>", opts)


-- file explorer
map(
  "n",
  "<Leader>n",
  "<cmd>NvimTreeToggle<cr>",
  opts
)

-- comment
map(
  "v",
  "<C-_>",
  "gcc",
  { remap = true }
)

-- mason
map(
  "n",
  "<Leader>m",
  "<cmd>Mason<CR>",
  opts
)
