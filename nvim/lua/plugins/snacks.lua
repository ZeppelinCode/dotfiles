-- Yank the selected explorer items (or the one under the cursor) to the register.
-- With `relative`, paths are relative to the explorer root (the project root
-- for <leader>e); anything outside that root stays absolute.
local function yank_paths(picker, relative)
  if vim.fn.mode():find("^[vV]") then
    picker.list:select()
  end
  local root = vim.fs.normalize(picker:cwd())
  local paths = {}
  for _, item in ipairs(picker:selected({ fallback = true })) do
    local path = vim.fs.normalize(Snacks.picker.util.path(item))
    if relative then
      if path == root then
        path = "."
      elseif path:sub(1, #root + 1) == root .. "/" then
        path = path:sub(#root + 2)
      end
    end
    table.insert(paths, path)
  end
  picker.list:set_selected()
  vim.fn.setreg(vim.v.register or "+", table.concat(paths, "\n"), "l")
  Snacks.notify.info("Yanked " .. (#paths == 1 and paths[1] or (#paths .. " paths")))
end

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          -- Show dotfiles and gitignored files in the file tree explorer
          explorer = {
            hidden = true,
            ignored = true,
            actions = {
              yank_relative = function(picker)
                yank_paths(picker, true)
              end,
              yank_absolute = function(picker)
                yank_paths(picker, false)
              end,
            },
            win = {
              list = {
                keys = {
                  -- y: path relative to the project root, Y: absolute path
                  ["y"] = { "yank_relative", mode = { "n", "x" } },
                  ["Y"] = { "yank_absolute", mode = { "n", "x" } },
                },
              },
            },
          },
          -- ...and make them searchable by name (<leader>ff, <leader><space>)
          files = {
            hidden = true,
            ignored = true,
          },
          -- ...and by content (<leader>/, <leader>sg, <leader>sG)
          grep = {
            hidden = true,
            ignored = true,
          },
          -- ...including word/selection grep (<leader>sw, <leader>sW)
          grep_word = {
            hidden = true,
            ignored = true,
          },
        },
      },
    },
  },
}
