return {
	{
		"mason-org/mason.nvim",
		opts = {
			-- Rounded border on the :Mason window, consistent with the other popups
			ui = { border = "rounded" },
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				-- System utilities
				"tree-sitter-cli",

				-- bash
				"shfmt",

				-- terraform
				"terraform-ls",

				-- ansible
				"ansible-language-server", -- NOTE: still need `pipx install ansible-core ansible-lint` manually on this machine

				-- helm
				"helm-ls",

				-- c
				"clangd",
				"clang-format",

				-- go
				"gopls",
				"goimports",

				-- lua
				"lua-language-server",
				"stylua",

				-- docker
				"docker-language-server",

				-- yaml
				"yaml-language-server",

				-- json
				"json-lsp",

				-- toml
				"taplo",

				-- javascript / typescript / vue
				"vtsls",
				"vue-language-server",
				"emmet-language-server",
				"tailwindcss-language-server",
				"prettier",
				"prettierd",
			},
		},
	},
}
