vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- Window navigation. At the edge of Neovim, carry on into the next tmux pane
-- (tmux.conf passes these keys through when a pane is running Neovim).
local function navigate(key, tmux_flag)
  return function()
    local before = vim.api.nvim_get_current_win()
    vim.cmd.wincmd(key)
    if vim.env.TMUX and vim.api.nvim_get_current_win() == before then
      vim.system({ "tmux", "select-pane", tmux_flag })
    end
  end
end

map("n", "<C-h>", navigate("h", "-L"))
map("n", "<C-j>", navigate("j", "-D"))
map("n", "<C-k>", navigate("k", "-U"))
map("n", "<C-l>", navigate("l", "-R"))

-- Windows has no job control, so Ctrl+Z cannot suspend Neovim there
if vim.fn.has("win32") == 1 then
  map({ "n", "v" }, "<C-z>", "<Nop>")
end

-- Move selected lines up/down
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor centred when jumping
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- Quick save / quit
map("n", "<leader>w", "<cmd>w<cr>")
map("n", "<leader>q", "<cmd>q<cr>")



-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- Linting
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

map("n", "<leader>ff", "<cmd>Telescope find_files<cr>",  { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",   { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>",     { desc = "Buffers" })
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "File tree" })

