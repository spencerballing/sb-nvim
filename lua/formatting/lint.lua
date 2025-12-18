-- ===================================================================
-- nvim-lint: Async Linting
-- ===================================================================

local status_ok, lint = pcall(require, "lint")
if not status_ok then
  return
end

-- Configure linters by filetype
lint.linters_by_ft = {
  -- JavaScript/TypeScript
  javascript = { "eslint_d" },
  javascriptreact = { "eslint_d" },
  typescript = { "eslint_d" },
  typescriptreact = { "eslint_d" },

  -- Go
  go = { "golangci-lint" },

  -- Python
  python = { "pylint" },

  -- Shell
  sh = { "shellcheck" },

  -- Markdown
  markdown = { "markdownlint" },
}

-- Auto-run linters on these events
local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = lint_augroup,
  callback = function()
    -- Only lint if linter is available for this filetype
    local ft = vim.bo.filetype
    if lint.linters_by_ft[ft] then
      lint.try_lint()
    end
  end,
})

-- Manual lint command
vim.api.nvim_create_user_command("Lint", function()
  lint.try_lint()
end, {})
