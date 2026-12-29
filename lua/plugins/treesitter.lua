local parsers = { "c", "cpp", "lua", "bash" }
local filetypes = { "c", "cpp", "lua", "sh" }

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    -- The main branch needs Neovim 0.12+; skip it cleanly on older versions
    cond = vim.fn.has("nvim-0.12") == 1,
    build = ":TSUpdate",
    config = function()
      -- Parsers are compiled by the tree-sitter CLI (no-op once installed)
      if vim.fn.executable("tree-sitter") == 1 then
        require("nvim-treesitter").install(parsers)
      end

      vim.api.nvim_create_autocmd("FileType", {
        pattern = filetypes,
        callback = function(args)
          -- Fails harmlessly until the parser has been installed
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
