local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- UI
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.wrap = false

-- Splits open naturally
opt.splitright = true
opt.splitbelow = true

-- Persistent undo
opt.undofile = true

-- Faster updates (important for LSP later)
opt.updatetime = 250

vim.cmd("highlight clear")
vim.o.background = "light"

vim.api.nvim_set_hl(0, "Normal",     { fg = "#000000", bg = "#fdf6e3" })
vim.api.nvim_set_hl(0, "Comment",    { fg = "#cc0000", italic = true })
vim.api.nvim_set_hl(0, "Keyword",    { fg = "#000000", bold = true })
vim.api.nvim_set_hl(0, "Type",       { fg = "#000000", bold = true })
vim.api.nvim_set_hl(0, "Boolean",    { fg = "#006400", bold = true })
vim.api.nvim_set_hl(0, "String",     { fg = "#1a3a5c" })
vim.api.nvim_set_hl(0, "Number",     { fg = "#000000" })
vim.api.nvim_set_hl(0, "Function",   { fg = "#000000" })
vim.api.nvim_set_hl(0, "Identifier", { fg = "#000000" })
vim.api.nvim_set_hl(0, "Operator",   { fg = "#000000" })
vim.api.nvim_set_hl(0, "LineNr",     { fg = "#aaaaaa", bg = "#fdf6e3" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#eee8d5" })
vim.api.nvim_set_hl(0, "Visual",     { bg = "#d0c8b0" })
vim.api.nvim_set_hl(0, "@boolean", { fg = "#006400", bold = true })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})
-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
