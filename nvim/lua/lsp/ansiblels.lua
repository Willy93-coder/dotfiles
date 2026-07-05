---@brief
---
--- https://github.com/ansible/ansible-language-server
---
--- `ansible-language-server` can be installed via `npm`:
--- ```sh
--- npm install -g @ansible/ansible-language-server
--- ```
---
--- ⚠️ NOT YET INSTALLED ON THIS MACHINE (as of writing): ansible-core and
--- ansible-lint are NOT managed by Mason — they must be installed manually
--- via pip/pipx when this machine actually needs to work with Ansible:
--- ```sh
--- pipx install ansible-core
--- pipx install ansible-lint
--- ```
--- Without these, ansiblels will attach but validation/linting won't work.
---
--- NOTE: this server only attaches to files Ansible itself recognizes as
--- playbooks/roles/tasks based on path heuristics (playbooks/, roles/,
--- tasks/, handlers/, etc.) or filename (site.yml). Generic YAML files are
--- left to yamlls. See filetypes.lua for the detection autocmd.

---@type vim.lsp.Config
return {
	cmd = { "ansible-language-server", "--stdio" },
	filetypes = { "yaml.ansible" },
	root_markers = { "ansible.cfg", ".ansible-lint", "inventory", ".git" },
	settings = {
		ansible = {
			ansible = {
				path = "ansible",
			},
			executionEnvironment = {
				enabled = false,
			},
			python = {
				interpreterPath = "python3",
			},
			validation = {
				enabled = true,
				lint = {
					enabled = true,
					path = "ansible-lint",
				},
			},
		},
	},
}
