-- Formatの設定
return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        -- Go言語: goimportsとgofmtを実行
        go = { "goimports", "gofmt" },
        -- Lua: styluaを実行
        lua = { "stylua" },
        -- JS/TS/React系に prettier を適用
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
      },
      -- 保存時に自動整形
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        if ft == "c" or ft == "cpp" then
          -- .clang-format が無いプロジェクトでは整形しない
          local found = vim.fs.find({ ".clang-format", "_clang-format" }, {
            upward = true,
            path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
          })
          if #found == 0 then
            return
          end
        end
        return { timeout_ms = 500, lsp_format = "fallback" }
      end,
    },
  },
}
