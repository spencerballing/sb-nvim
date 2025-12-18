-- ===================================================================
-- nvim-cmp: Completion Engine
-- ===================================================================

local status_ok, cmp = pcall(require, "cmp")
if not status_ok then
  return
end

local status_ok_snip, luasnip = pcall(require, "luasnip")
if not status_ok_snip then
  return
end

-- Load VS Code style snippets (optional, for compatibility)
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },

  -- Completion window styling
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },

  -- ===================================================================
  -- Keybindings
  -- ===================================================================
  mapping = cmp.mapping.preset.insert({
    -- Tab: Trigger completion or select next item
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),

    -- Shift-Tab: Select previous item
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),

    -- Enter: Confirm completion
    ["<CR>"] = cmp.mapping.confirm({ select = false }), -- Only confirm explicitly selected items

    -- Ctrl-Space: Trigger completion manually
    ["<C-Space>"] = cmp.mapping.complete(),

    -- Ctrl-e: Close completion menu
    ["<C-e>"] = cmp.mapping.abort(),

    -- Scroll docs
    ["<C-d>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
  }),

  -- Completion sources (in priority order)
  sources = cmp.config.sources({
    { name = "nvim_lsp" },  -- LSP completion
    { name = "luasnip" },   -- Snippet completion
    { name = "buffer" },    -- Buffer words
    { name = "path" },      -- File paths
  }),

  -- Formatting (icons and source labels)
  formatting = {
    format = function(entry, vim_item)
      -- Add source name
      vim_item.menu = ({
        nvim_lsp = "[LSP]",
        luasnip = "[Snippet]",
        buffer = "[Buffer]",
        path = "[Path]",
      })[entry.source.name]
      return vim_item
    end,
  },

  -- Experimental features
  experimental = {
    ghost_text = false, -- Disable ghost text (can be distracting)
  },
})

-- Command-line completion for `/` search
cmp.setup.cmdline("/", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = "buffer" }
  }
})

-- Command-line completion for `:` commands
cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = "path" }
  }, {
    { name = "cmdline" }
  })
})
