-- Function-key shortcuts on top of the LazyVim dap.core extra's <leader>d* mappings
return {
  {
    "mfussenegger/nvim-dap",
    keys = {
      { "<F9>", function() require("dap").continue() end, desc = "Debug: Continue" },
      { "<F8>", function() require("dap").step_over() end, desc = "Debug: Step Over" },
      { "<F7>", function() require("dap").step_into() end, desc = "Debug: Step Into" },
    },
  },
}
