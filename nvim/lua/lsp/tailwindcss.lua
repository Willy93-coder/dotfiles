---@type vim.lsp.Config
return {
	cmd = { "tailwindcss-language-server", "--stdio" },

	-- Tailwind should attach to these buffers
	filetypes = {
		-- html / templating
		"astro",
		"astro-markdown",
		"gohtml",
		"gohtmltmpl",
		"html",
		"markdown",
		"mdx",

		-- css
		"css",
		"less",
		"postcss",
		"sass",
		"scss",
		"stylus",
		"sugarss",

		-- js/ts
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",

		-- frameworks / mixed
		"vue",
		"svelte",
		"templ",
	},

	-- Neovim 0.11 style root detection
	root_markers = {
		-- Generic Tailwind / PostCSS
		"tailwind.config.js",
		"tailwind.config.cjs",
		"tailwind.config.mjs",
		"tailwind.config.ts",
		"postcss.config.js",
		"postcss.config.cjs",
		"postcss.config.mjs",
		"postcss.config.ts",

		-- Nuxt
		"nuxt.config.ts",
		"nuxt.config.js",

		-- Fallback (Tailwind v4 can work without tailwind.config.*)
		"package.json",
		".git",
	},

	settings = {
		tailwindCSS = {
			validate = true,
			lint = {
				cssConflict = "warning",
				invalidApply = "error",
				invalidScreen = "error",
				invalidVariant = "error",
				invalidConfigPath = "error",
				invalidTailwindDirective = "error",
				recommendedVariantOrder = "warning",
			},
			classAttributes = {
				"class",
				"className",
				"class:list",
				"classList",
				"ngClass",
			},
			includeLanguages = {
				templ = "html",
			},
		},
	},
}
