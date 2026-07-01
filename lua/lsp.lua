-- Keymaps when LSP attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local buf = args.buf
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = buf, desc = desc })
    end

    map("gd", vim.lsp.buf.definition,     "Go to definition")
    map("gD", vim.lsp.buf.declaration,    "Go to declaration")
    map("gr", vim.lsp.buf.references,     "References")
    map("K",  vim.lsp.buf.hover,          "Hover docs")
    map("<leader>rn", vim.lsp.buf.rename,      "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
  end,
})

-- C/C++
vim.lsp.config("clangd", {
  cmd = { "clangd" },
  filetypes = { "c", "cpp" },
})

vim.lsp.enable("clangd")
