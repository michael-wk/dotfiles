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
  root_markers = { "compile_commands.json", ".git" },
  before_init = function(params, config)
    -- A compile_commands.json in the project root may have been rewritten with
    -- /mnt/c paths for WSL. On Windows, use the original from build/ instead.
    if vim.fn.has("win32") == 1 and config.root_dir then
      local build = vim.fs.joinpath(config.root_dir, "build")
      if vim.uv.fs_stat(vim.fs.joinpath(build, "compile_commands.json")) then
        params.initializationOptions = vim.tbl_extend("force",
          params.initializationOptions or {}, { compilationDatabasePath = build })
      end
    end
  end,
})

vim.lsp.enable("clangd")
