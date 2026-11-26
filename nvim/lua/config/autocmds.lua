-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Save all modified buffers when moving into a non-file window (explorer, terminal, picker, lazygit...)
-- or when Neovim loses focus
vim.api.nvim_create_autocmd({ "WinEnter", "FocusLost" }, {
  group = vim.api.nvim_create_augroup("autosave_all", { clear = true }),
  callback = function(ev)
    if ev.event == "FocusLost" or vim.bo.buftype ~= "" then
      vim.cmd("silent! wall")
    end
  end,
})
