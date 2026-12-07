-- LSPの設定
return {
	{
		"neovim/nvim-lspconfig",
		config = function()
			-- matlab用の設定
			vim.lsp.config("matlab_ls", {
				cmd = { "matlab-language-server", "--stdio" },
				filetypes = { "matlab" },
				settings = {
					MATLAB = {
						installPath = "/Applications/MATLAB_R2025b.app", -- MATLABのインストールパスを指定
						indexWorkspace = true,
						matlabConnectionTiming = "onStart",
						telemetry = false,
					},
				},
			})

			-- yaml用の設定(CloudFormationの短縮構文タグを認識させる)
			vim.lsp.config("yamlls", {
				settings = {
					yaml = {
						customTags = {
							"!Ref scalar",
							"!Sub scalar",
							"!GetAtt scalar",
							"!GetAZs scalar",
							"!ImportValue scalar",
							"!Join sequence",
							"!Select sequence",
							"!Split sequence",
							"!FindInMap sequence",
							"!Base64 scalar",
							"!Cidr sequence",
							"!Condition scalar",
							"!If sequence",
							"!Not sequence",
							"!Equals sequence",
							"!And sequence",
							"!Or sequence",
						},
					},
				},
			})

			-- C/C++用の設定(システムのgcc/g++のヘッダを認識させる)
			vim.lsp.config("clangd", {
				cmd = {
					"clangd",
					"--background-index",
					"--clang-tidy",
					"--query-driver=/usr/bin/gcc,/usr/bin/g++,/usr/bin/cc,/usr/bin/c++,/nix/store/*/bin/*",
				},
			})

			-- 使うサーバーを名前で指定して有効化する
			vim.lsp.enable({
				"ts_ls",
				"tailwindcss",
				"cssls",
				"gopls",
				"lua_ls",
				"pyright",
				"yamlls",
				"nil_ls",
				"matlab_ls",
				"clangd",
			})

			-- キーバインド設定
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					local opts = { buffer = ev.buf }
					-- 定義ジャンプ(Go Definition) -> gd
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					-- 情報表示(Hover) -> K
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					-- リネーム(変数名変更) -> <Space>rn
					vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
					-- コードアクション(修正提案) -> <Space>ca
					vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, opts)
					-- 参照先一覧 -> gr
					vim.keymap.set("n", "gr", require("telescope.builtin").lsp_references, opts)
				end,
			})
		end,
	},
}
