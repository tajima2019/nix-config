-- gccと打つとその行はコメントアウト
return {
  {
    "nvim-mini/mini.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
    config = function()
      require("ts_context_commentstring").setup({ enable_autocmd = false })
      require("mini.comment").setup({
        options = {
          custom_commentstring = function()
            return require("ts_context_commentstring").calculate_commentstring()
              or vim.bo.commentstring
          end,
        },
      })
      vim.keymap.set("n", "<C-_>", "gcc", { remap = true, desc = "Toggle Comment Line" })
      vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle Comment Line" })
      vim.keymap.set("v", "<C-_>", "gc", { remap = true, desc = "Toggle Comment Selection" })
      vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle Comment Selection" })
    end,
  },
}
