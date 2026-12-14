return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Inline inferred types take too much room (long generics); keep them off.
      -- Use K (hover) on a symbol to see its type, or <leader>uh to toggle hints for the buffer.
      inlay_hints = { enabled = false },
    },
  },
}
