local present, base46 = pcall(require, "base46")
if not present or not base46._DMS_SUPPORT then
	vim.notify(
		"base46 plugin not found or incorrect, make sure to install duxlabs-dev/base46",
		vim.log.levels.ERROR,
		{ title = "dms integration" }
	)
	return
end

local config_home = vim.env.XDG_CONFIG_HOME
if not config_home or config_home == "" then
	config_home = vim.fs.joinpath(vim.env.HOME, ".config")
end
local settings_file_path = vim.fs.joinpath(config_home, "dms", "settings.json")
local settings_file = io.open(settings_file_path, "r")
if not settings_file then
	vim.notify(
		"cannnot read dms settings file at '" .. settings_file_path .. "'",
		vim.log.levels.ERROR,
		{ title = "dms integration" }
	)
	return
end
local settings = vim.json.decode(settings_file:read("*a"))
settings_file:close()

local mode = vim.system({ "dms", "ipc", "call", "theme", "getMode" }, { text = true }):wait().stdout or ""
if mode:match("light") then
	vim.o.background = "light"
elseif mode:match("dark") then
	vim.o.background = "dark"
end

if settings.terminalsAlwaysDark then
	vim.o.background = "dark"
end

local current_file_path = debug.getinfo(1, "S").source:sub(2)
local theme_base = vim.tbl_get(settings, "matugenTemplateNeovimSettings", vim.o.background, "baseTheme")
	or ("github_" .. vim.o.background)
local harmony = vim.tbl_get(settings, "matugenTemplateNeovimSettings", vim.o.background, "harmony") or 0.5
local theme_name = "dms"

if not _G._matugen_theme_watcher then
	local uv = vim.uv
	local watcher = { uv.new_fs_event(), uv.new_fs_event(), reload_timer = uv.new_timer() }
	_G._matugen_theme_watcher = watcher

	local debounce_time = 100 -- ms
	local function handler()
		watcher.reload_timer:stop()
		watcher.reload_timer:start(
			debounce_time,
			0,
			vim.schedule_wrap(function()
				base46.theme_tables[theme_name] = nil
				if vim.g.colors_name == theme_name then
					vim.cmd.colorscheme(theme_name)
					vim.notify("Theme reload", vim.log.levels.INFO, { title = "dms integration" })
				end
				-- NOTE: contrary to what the documentation says, uv fs events usually do not manage to react to more than one edit.
				-- I understand that this is not intended: some edit processes in a typical system (e.g. the one neovim uses with
				-- multiple renames and changes) make things hard to follow for libuv. Therefore, a restart is the best option.
				watcher[1]:stop()
				watcher[2]:stop()
				watcher[1]:start(current_file_path, {}, handler)
				watcher[2]:start(settings_file_path, {}, handler)
			end)
		)
	end
	watcher[1]:start(current_file_path, {}, handler)
	watcher[2]:start(settings_file_path, {}, handler)
end

local theme = base46.theme_tables[theme_name]
if not theme or theme.type ~= vim.o.background then
	local builtin = vim.deepcopy(assert(base46.get_builtin_theme(theme_base)))
	local harmonized = base46.theme_harmonize(builtin, "#d0bcff", harmony)
	if settings.matugenTemplateNeovimSetBackground ~= false then
		harmonized = base46.theme_set_bg(harmonized, "#141218")
	end

	base46.theme_tables[theme_name] = harmonized
end

base46.load(theme_name)
vim.g.colors_name = theme_name
