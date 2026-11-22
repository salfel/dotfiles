return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			go = { "gofmt" },
			python = { "black" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			astro = { "prettier" },
			javascript = { "biome" },
			typescript = { "biome" },
			css = { "prettier" },
			nix = { "alejandra" },
			cmake = { "cmake_format" },
			pascal = { "ptop" },
			sh = { "beautysh" },
			blade = { "blade-formatter" },
			qml = { "qmlformat" },
		},
		formatters = {
			["clang-format"] = {
				prepend_args = { "--fallback-style=Microsoft" },
			},
		},
		format_on_save = {
			timeout_ms = 3000,
			lsp_format = "fallback",
		},
	},
}
