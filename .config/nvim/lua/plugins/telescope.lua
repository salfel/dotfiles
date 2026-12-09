return {
	"nvim-telescope/telescope.nvim",
	branch = "master",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	config = function()
		local actions = require("telescope.actions")

		local function project_root()
			local root = vim.fs.root(0, { "CMakePresets.json", "CMakeLists.txt", ".git" })
			return root or vim.fn.getcwd()
		end

		require("telescope").setup({
			defaults = {
				vimgrep_arguments = {
					"rg",
					"--color=never",
					"--no-heading",
					"--with-filename",
					"--line-number",
					"--column",
					"--smart-case",
					"--hidden",
				},
				file_ignore_patterns = {
					"node_modules",
					"vendor",
					".git/",
					"target",
					"dist",
					".pio/",
					"build",
					".cache/",
					".ccls-cache",
					"lib",
					"obj",
					"tmux/plugins",
					".vscode",
				},
				mappings = {
					i = {
						["<esc>"] = actions.close,
					},
				},
			},
			pickers = {
				find_files = {
					hidden = true,
					no_ignore = true,
					path_display = { "truncate" },
				},
				oldfiles = {
					prompt_title = "History",
				},
			},
			extensions = {
				fzf = {
					fuzzy = true,
				},
			},
		})

		require("telescope").load_extension("fzf")

		local wk = require("which-key")
		local builtin = require("telescope.builtin")

		wk.add({
			{ "<leader>f", group = "[F]ind" },
			{
				"<leader>ff",
				function()
					builtin.find_files({ cwd = project_root() })
				end,
				desc = "Find Files",
			},
			{ "<leader>fh", builtin.oldfiles, desc = "History" },
			{
				"<leader>fg",
				function()
					builtin.live_grep({ cwd = project_root() })
				end,
				desc = "Live Grep",
			},
			{ "<leader>fb", builtin.buffers, desc = "Buffers" },
			{ "<leader>fs", builtin.lsp_workspace_symbols, desc = "Lsp Symbols" },
		})
	end,
}
