return {
  {
    "mfussenegger/nvim-lint",
    config = function()
      local lint = require("lint")

      -- The Cppcheck installer does not add itself to PATH, and the copy that
      -- ships with Strawberry Perl is broken, so look in Program Files first
      if vim.fn.has("win32") == 1 then
        local dir = (vim.env.ProgramFiles or "C:\\Program Files") .. "\\Cppcheck"
        if vim.fn.isdirectory(dir) == 1 then
          vim.env.PATH = dir .. ";" .. vim.env.PATH
        end
      end

      lint.linters_by_ft = {
        c   = { "cppcheck" },
        cpp = { "cppcheck" },
        lua  = { "luacheck" },
        sh   = { "shellcheck" },
      }

      -- Lint on save, skipping linters that are not installed on this machine
      vim.api.nvim_create_autocmd("BufWritePost", {
        callback = function()
          local names = vim.tbl_filter(function(name)
            return vim.fn.executable(name) == 1
          end, lint.linters_by_ft[vim.bo.filetype] or {})
          if #names > 0 then
            lint.try_lint(names)
          end
        end,
      })
    end,
  },
}
