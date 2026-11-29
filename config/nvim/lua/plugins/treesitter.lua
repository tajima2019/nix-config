-- シンタックスハイライト
return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      -- parser をインストールする(インストール済みなら何もしない)
      require("nvim-treesitter").install({
        "lua", "python", "vim", "vimdoc",
        "javascript", "typescript", "tsx", "html", "css",
      })

      -- ハイライトは自分で開始する
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "lua", "python", "vim", "javascript", "javascriptreact", "typescript", "typescriptreact", "html", "css" },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
