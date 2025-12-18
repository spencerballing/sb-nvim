-- ===================================================================
-- nvim-autopairs Configuration
-- Modern auto-pairing plugin compatible with Neovim 0.11+
-- ===================================================================

local ok, autopairs = pcall(require, 'nvim-autopairs')
if not ok then
  return
end

autopairs.setup({
  check_ts = true,  -- Use Tree-sitter to check for pairs
  ts_config = {
    lua = {'string'},  -- Don't add pairs in Lua string Tree-sitter nodes
    javascript = {'template_string'},  -- Don't add pairs in JS template strings
    java = false,  -- Don't check Tree-sitter on Java
  },
  disable_filetype = { "TelescopePrompt", "vim" },
  fast_wrap = {
    map = '<M-e>',
    chars = { '{', '[', '(', '"', "'" },
    pattern = [=[[%'%"%)%>%]%)%}%,]]=],
    end_key = '$',
    keys = 'qwertyuiopzxcvbnmasdfghjkl',
    check_comma = true,
    highlight = 'Search',
    highlight_grey='Comment'
  },
})

-- Integration with nvim-cmp (if available)
local cmp_ok, cmp = pcall(require, 'cmp')
if cmp_ok then
  local cmp_autopairs = require('nvim-autopairs.completion.cmp')
  cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
end
