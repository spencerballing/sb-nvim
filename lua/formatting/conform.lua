-- ===================================================================
-- conform.nvim: Code Formatting
-- ===================================================================

local status_ok, conform = pcall(require, "conform")
if not status_ok then
  return
end

conform.setup({
  -- Define formatters by filetype
  formatters_by_ft = {
    -- JavaScript/TypeScript
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },

    -- Web
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },

    -- Lua (for Neovim config)
    lua = { "stylua" },

    -- Go
    go = { "gofmt", "goimports" },

    -- Python
    python = { "black", "isort" },
  },

  -- Format on save
  format_on_save = {
    -- Timeout in milliseconds
    timeout_ms = 500,
    -- Use LSP fallback if formatter not available
    lsp_fallback = true,
  },

  -- Formatters configuration
  formatters = {
    prettier = {
      -- Use project's prettier config if available
      prepend_args = function()
        return {}
      end,
    },
  },
})

-- Manual format command (mapped to <leader>f in LSP keymaps)
vim.api.nvim_create_user_command("Format", function(args)
  local range = nil
  if args.count ~= -1 then
    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
    range = {
      start = { args.line1, 0 },
      ["end"] = { args.line2, end_line:len() },
    }
  end
  require("conform").format({ async = true, lsp_fallback = true, range = range })
end, { range = true })
