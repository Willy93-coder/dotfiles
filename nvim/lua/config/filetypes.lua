-- Neovim doesn't natively detect these compound/sub filetypes, so we
-- pattern-match by path/filename, mirroring what VS Code's Ansible and
-- Helm extensions do. This is what allows ansiblels/helm_ls to attach
-- (see lsp/ansiblels.lua and lsp/helm_ls.lua), while plain yaml falls
-- through to yamlls.

local ansible_group = vim.api.nvim_create_augroup("FiletypeAnsible", { clear = true })

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	group = ansible_group,
	pattern = {
		-- common Ansible directory layout
		"*/playbooks/*.yml",
		"*/playbooks/*.yaml",
		"*/roles/*/tasks/*.yml",
		"*/roles/*/tasks/*.yaml",
		"*/roles/*/handlers/*.yml",
		"*/roles/*/handlers/*.yaml",
		"*/roles/*/defaults/*.yml",
		"*/roles/*/defaults/*.yaml",
		"*/roles/*/vars/*.yml",
		"*/roles/*/vars/*.yaml",
		"*/group_vars/*.yml",
		"*/group_vars/*.yaml",
		"*/host_vars/*.yml",
		"*/host_vars/*.yaml",
		-- common top-level filenames
		"*playbook.yml",
		"*playbook.yaml",
		"site.yml",
		"site.yaml",
	},
	callback = function(args)
		vim.bo[args.buf].filetype = "yaml.ansible"
	end,
})

local helm_group = vim.api.nvim_create_augroup("FiletypeHelm", { clear = true })

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	group = helm_group,
	pattern = {
		"*/templates/*.yaml",
		"*/templates/*.yml",
		"*/templates/*.tpl",
		"*/templates/NOTES.txt",
		"*helmfile.yaml",
		"*helmfile.yml",
	},
	callback = function(args)
		vim.bo[args.buf].filetype = "helm"
	end,
})
