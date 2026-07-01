return {
  {
    "mfussenegger/nvim-lint",
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        c   = { "cppcheck" },
        cpp = { "cppcheck" },
        lua  = { "luacheck" },
        sh   = { "shellcheck" },
      }

      -- Lint on save
      vim.api.nvim_create_autocmd("BufWritePost", {
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
