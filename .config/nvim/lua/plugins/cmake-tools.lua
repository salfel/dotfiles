return {
	"Civitasv/cmake-tools.nvim",
	cmd = {
		"CMakeGenerate",
		"CMakeBuild",
		"CMakeRun",
		"CMakeDebug",
		"CMakeSelectBuildTarget",
		"CMakeSelectConfigurePreset",
	},
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {
		cmake_use_preset = true,
		cmake_regenerate_on_save = true,
		cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON" },
		cmake_compile_commands_options = {
			action = "soft_link",
			target = function()
				return vim.fn.getcwd()
			end,
		},
	},
}
