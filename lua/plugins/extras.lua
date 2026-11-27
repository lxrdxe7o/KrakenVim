return {
	-- Wakatime tracking
	{ "wakatime/vim-wakatime", lazy = false },

	-- Discord Rich Presence (cord.nvim — actively maintained replacement for presence.nvim)
	{
		"vyfor/cord.nvim",
		event = "VeryLazy",
		opts = {
			-- Equivalent of presence.nvim's neovim_image_text / main_image
			details = "Editing in KRAKENVIM",
			display = {
				-- Theme controls the icon set; default uses Nerd Font icons
				theme = "default",
			},
			client = {
				-- Status text shown on the rich presence card
				status = "KRAKENVIM",
			},
		},
	},

	-- Pomo: Pomodoro timer
	{
		"epwalsh/pomo.nvim",
		version = "*",
		lazy = true,
		cmd = { "TimerStart", "TimerRepeat", "TimerSession" },
		dependencies = { "rcarriga/nvim-notify" },
		opts = {},
		keys = {
			{ "<leader>tp", "<cmd>TimerStart 25m<cr>", desc = "Start Pomodoro (25m)" },
			{ "<leader>tb", "<cmd>TimerStart 5m<cr>", desc = "Start Break (5m)" },
			{ "<leader>ts", "<cmd>TimerSession pomodoro<cr>", desc = "Start Pomodoro Session" },
		},
	},

	-- Typr: Typing practice
	{
		"nvzone/typr",
		dependencies = "nvzone/volt",
		cmd = { "Typr", "TyprStats" },
		opts = {},
		keys = {
			{ "<leader>ty", "<cmd>Typr<cr>", desc = "Start Typr" },
		},
	},

	-- Obsidian.nvim
	{
		"epwalsh/obsidian.nvim",
		version = "*",
		lazy = true,
		-- Only load when inside a vault directory
		event = {
			"BufReadPre " .. vim.fn.expand("~") .. "/vaults/**.md",
			"BufNewFile " .. vim.fn.expand("~") .. "/vaults/**.md",
		},
		dependencies = { "nvim-lua/plenary.nvim" },
		cond = function()
			-- Only enable if at least one vault directory exists
			return vim.fn.isdirectory(vim.fn.expand("~/vaults/personal")) == 1
				or vim.fn.isdirectory(vim.fn.expand("~/vaults/work")) == 1
		end,
		opts = {
			workspaces = {
				{ name = "personal", path = "~/vaults/personal" },
				{ name = "work", path = "~/vaults/work" },
			},
			notes_subdir = "notes",
			daily_notes = {
				folder = "daily",
				date_format = "%Y-%m-%d",
			},
			completion = {
				nvim_cmp = true,
				min_chars = 2,
			},
			mappings = {
				["gf"] = {
					action = function()
						return require("obsidian").util.gf_passthrough()
					end,
					opts = { noremap = false, expr = true, buffer = true },
				},
			},
			ui = {
				enable = true,
				checkboxes = {
					[" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
					["x"] = { char = "", hl_group = "ObsidianDone" },
				},
			},
		},
		keys = {
			{ "<leader>On", "<cmd>ObsidianNew<cr>", desc = "New Obsidian Note" },
			{ "<leader>Oo", "<cmd>ObsidianOpen<cr>", desc = "Open in Obsidian" },
			{ "<leader>Os", "<cmd>ObsidianSearch<cr>", desc = "Search Obsidian" },
			{ "<leader>Oq", "<cmd>ObsidianQuickSwitch<cr>", desc = "Quick Switch" },
			{ "<leader>Ob", "<cmd>ObsidianBacklinks<cr>", desc = "Show Backlinks" },
			{ "<leader>Od", "<cmd>ObsidianToday<cr>", desc = "Daily Note" },
		},
	},
}
