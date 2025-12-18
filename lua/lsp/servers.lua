-- ===================================================================
-- Simplified LSP Server Configurations
-- ===================================================================

-- Only load if lspconfig is available
local ok, lspconfig = pcall(require, 'lspconfig')
if not ok then
  return
end

local ok_cmp, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
local capabilities = ok_cmp and cmp_nvim_lsp.default_capabilities() or {}

-- Simple on_attach function for keybindings
local on_attach = function(client, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }

  -- LSP keybindings
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
  vim.keymap.set('n', 'gy', vim.lsp.buf.type_definition, opts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
  vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
  -- Format buffer (changed from <leader>f to avoid conflict with FZF)
  vim.keymap.set('n', '<leader>lf', function()
    vim.lsp.buf.format({ async = true })
  end, opts)
end

-- TypeScript/JavaScript - uses system-installed typescript-language-server
-- Install with: npm install -g typescript-language-server typescript
pcall(function()
  lspconfig.ts_ls.setup({
    on_attach = on_attach,
    capabilities = capabilities,
  })
end)

-- JSON - uses system-installed vscode-langservers-extracted
-- Install with: npm install -g vscode-langservers-extracted
pcall(function()
  lspconfig.jsonls.setup({
    on_attach = on_attach,
    capabilities = capabilities,
  })
end)

-- Lua - uses system-installed lua-language-server
-- Install via package manager or from GitHub
pcall(function()
  lspconfig.lua_ls.setup({
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
      Lua = {
        diagnostics = {
          globals = { 'vim' },
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true),
          checkThirdParty = false,
        },
        telemetry = { enable = false },
      },
    },
  })
end)

-- ESLint - uses system-installed vscode-langservers-extracted
pcall(function()
  lspconfig.eslint.setup({
    on_attach = on_attach,
    capabilities = capabilities,
  })
end)
