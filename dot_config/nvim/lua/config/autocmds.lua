-- Autocmds are automatically loaded on the VeryLazy event Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
-- Replace non-breaking spaces (U+00A0) in pasted text with regular spaces
local originalPaste = vim.paste
vim.paste = function(lines, phase)
  for i, line in ipairs(lines) do
    lines[i] = (line:gsub("\194\160", " "))
  end
  return originalPaste(lines, phase)
end
