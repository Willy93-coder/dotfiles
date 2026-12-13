return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			-- Customize or remove this keymap to your liking
			"<leader>f",
			function()
				require("conform").format({ async = true })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	opts = {
		-- Define your formatters
		formatters_by_ft = {
			-- lua
			lua = { "stylua" },

			-- go
			go = { "gofmt", "goimports" },

			-- javascript/typescript ecosystem
			javascript = { "prettierd", "prettier", stop_after_first = true },
			typescript = { "prettierd", "prettier", stop_after_first = true },
			javascriptreact = { "prettierd", "prettier", stop_after_first = true },
			typescriptreact = { "prettierd", "prettier", stop_after_first = true },
			vue = { "prettierd", "prettier", stop_after_first = true },
			css = { "prettierd", "prettier", stop_after_first = true },
			html = { "prettierd", "prettier", stop_after_first = true },
			json = { "prettierd", "prettier", stop_after_first = true },
			jsonc = { "prettierd", "prettier", stop_after_first = true },
			yaml = { "prettierd", "prettier", stop_after_first = true },
			markdown = { "prettierd", "prettier", stop_after_first = true },
			graphql = { "prettierd", "prettier", stop_after_first = true },

			-- toml
			toml = { "taplo" },

			-- bash
			sh = { "shfmt" },
			bash = { "shfmt" },

			-- c / c++
			c = { "clang_format" },
			cpp = { "clang_format" },

			-- terraform
			terraform = { "terraform_fmt" },
			["terraform-vars"] = { "terraform_fmt" },

			-- ansible (still plain YAML under the hood, same formatter as yaml)
			["yaml.ansible"] = { "prettierd", "prettier", stop_after_first = true },

			-- helm is intentionally NOT here: charts mix Go template syntax
			-- ({{ .Values.foo }}) into YAML, and prettier can mangle that.
			-- Leave formatting to helm_ls itself for now (<leader>f still
			-- works via vim.lsp.buf.format fallback, see lsp_format below).
		},
		-- Set default options
		default_format_opts = {
			lsp_format = "fallback",
		},
		-- Set up format-on-save
		format_on_save = { timeout_ms = 500 },
		-- Customize formatters
		formatters = {
			shfmt = {
				append_args = { "-i", "2" },
			},
		},
	},
	init = function()
		-- If you want the formatexpr, here is the place to set it
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
