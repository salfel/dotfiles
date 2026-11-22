local function set_tab_width(filetype, width)
	vim.api.nvim_create_autocmd("FileType", {
		pattern = filetype,
		callback = function()
			vim.bo.tabstop = width
			vim.bo.shiftwidth = width
		end,
	})
end

local function set_options(filetype, options)
	vim.api.nvim_create_autocmd("FileType", {
		pattern = filetype,
		callback = function()
			for key, value in pairs(options) do
				vim.opt_local[key] = value
			end
		end,
	})
end

local luals_settings = {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = { enable = false },
		},
	},
}

local pyright_settings = {
	settings = {
		python = {
			venvPath = ".",
			venv = "venv",
		},
	},
}

local function java_root(bufnr, on_dir)
	local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
	while dir do
		if vim.fn.isdirectory(dir .. "/src/main/java") == 1 or vim.fn.isdirectory(dir .. "/src/test/java") == 1 then
			on_dir(dir)
			return
		end
		local parent = vim.fs.dirname(dir)
		if parent == dir then
			break
		end
		dir = parent
	end

	-- Fall back to normal Maven/Gradle or repository roots for other projects.
	on_dir(vim.fs.root(bufnr, {
		"pom.xml",
		"build.gradle",
		"build.gradle.kts",
		"settings.gradle",
		"settings.gradle.kts",
		".git",
	}))
end

local jdtls_settings = {
	-- This assignment has no Maven/Gradle descriptor. Its Java project lives
	-- under src/wordladder and uses the conventional nested source folders.
	root_dir = java_root,
	settings = {
		java = {
			project = {
				sourcePaths = { "src/main/java", "src/test/java" },
				referencedLibraries = {
					"/home/felix/dev/classroom/drei/swj/lib/**/*.jar",
				},
			},
			configuration = {
				runtimes = {
					{
						name = "JavaSE-25",
						path = "/run/current-system/sw/lib/openjdk",
						default = true,
					},
				},
			},
		},
	},
}

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"mfussenegger/nvim-jdtls",
	},
	config = function()
		require("mason").setup({
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
		})
		require("mason-lspconfig").setup({
			ensure_installed = { "gopls", "astro", "pyright", "bashls" },
		})

		-- CMake Tools generates compile_commands.json from the project's CMake
		-- configuration. clangd reads it for the actual compiler flags,
		-- include paths, defines, and language standard.
		vim.lsp.config("clangd", {
			cmd = { "clangd", "--background-index", "--clang-tidy" },
			root_markers = { "compile_commands.json", "CMakeLists.txt", ".clangd", ".git" },
		})

		-- Language Servers not able to be installed through mason due to dynamic linking
		local custom_lsp_servers = {
			"nixd",
			"clangd",
			"lua_ls",
			"zls",
			"rust_analyzer",
			"cmake",
			"ols",
			"jdtls",
			"texlab",
			"intelephense",
			"qmlls",
		}
		vim.lsp.enable(custom_lsp_servers)

		vim.lsp.config("lua_ls", luals_settings)
		vim.lsp.config("pyright", pyright_settings)
		vim.lsp.config("jdtls", jdtls_settings)

		-- tabs are of length 2 in nix
		set_tab_width("nix", 2)

		set_options("markdown", {
			wrap = true,
			linebreak = true,
		})

		vim.keymap.set("n", "[d", function()
			vim.diagnostic.jump({ count = 1, float = true })
		end)
		vim.keymap.set("n", "]d", function()
			vim.diagnostic.jump({ count = -1, float = true })
		end)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition)
		vim.keymap.set("n", "ga", vim.lsp.buf.code_action)
		vim.keymap.set("n", "gr", vim.lsp.buf.references)
		vim.keymap.set("n", "gl", vim.diagnostic.open_float)
		vim.keymap.set("n", "K", vim.lsp.buf.hover)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)

		vim.diagnostic.config({
			virtual_text = true,
			signs = true,
			underline = true,
			update_in_insert = false,
		})

		vim.filetype.add({
			extension = {
				axaml = "xml",
			},
		})

		vim.filetype.add({
			extension = {
				blade = "%.blade.php",
			},
		})
	end,
}
