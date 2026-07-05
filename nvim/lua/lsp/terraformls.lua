---@brief
---
--- https://github.com/hashicorp/terraform-ls
---
--- `terraform-ls` can be installed via mason, or manually downloaded from
--- https://releases.hashicorp.com/terraform-ls/
---
--- Provides completion, validation, and hover for Terraform/OpenTofu:
--- - resource/data source attribute completion (including provider schemas)
--- - module call completion (local + registry modules)
--- - go-to-definition across modules and variables
--- - formatting (terraform fmt) — also wired into conform.nvim as fallback

---@type vim.lsp.Config
return {
	cmd = { "terraform-ls", "serve" },
	filetypes = { "terraform", "terraform-vars" },
	root_markers = { ".terraform", ".git" },
	settings = {
		terraform = {
			validation = {
				enableEnhancedValidation = true,
			},
		},
	},
}
