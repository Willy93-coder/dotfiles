---@brief
---
--- https://github.com/mrjosh/helm-ls
---
--- `helm_ls` can be installed via mason, or via go:
--- ```sh
--- go install github.com/mrjosh/helm-ls@latest
--- ```
---
--- Provides completion/hover for Helm chart templates (templates/*.yaml),
--- including Sprig functions, builtin objects (.Values, .Release, .Chart).
--- Delegates plain YAML (Chart.yaml, values.yaml) formatting/linting to
--- yamlls internally — you don't need to disable yamlls for those files.

---@type vim.lsp.Config
return {
	cmd = { "helm_ls", "serve" },
	filetypes = { "helm" },
	root_markers = { "Chart.yaml", ".git" },
	settings = {
		["helm-ls"] = {
			yamlls = {
				enabled = true,
				diagnosticsLimit = 50,
				showDiagnosticsDirectly = false,
				path = "yaml-language-server",
			},
		},
	},
}
