---@diagnostic disable: undefined-global

-- Config
rex.bind("cmd+r", "client.config.reload")

-- Modes
rex.bind("control+space>[", "pane.copy_mode.enter")

-- Sessions
rex.bind("cmd+x", "session.close")
-- TODO: Create an action that allows me to create sessions based on directories, similar to TMUX

-- Tabs
rex.bind("control+space>l", "client.tab.next")
rex.bind("control+space>h", "client.tab.previous")
rex.bind("control+space>x", "client.tab.close")
rex.bind("control+space>c", "client.tab.new")

-- Panes
rex.bind("control+space>f", "pane.zoom")
rex.bind("control+space>.", "pane.float")

-- testing
rex.action({
	name = "session_dispenser",
	title = "Open Session Dispenser",
	run = function(ctx, args)
		local HOME = os.getenv("HOME")

		local DIRS = {
			HOME .. "/Documents",
			HOME .. "/.config",
		}

		local function get_dirs(a)
			local items = {}

			local result = rex.exec({ "ls", "-Ap" }, { cwd = a })
			if not result.ok then
				rex.log("ls failed in " .. a .. ": " .. result.stderr)
				return items
			end

			for entry in result.stdout:gmatch("[^\n]+") do
				local name = entry:match("^(.*)/$")
				if name then
					items[#items + 1] = name
				end
			end
			return items
		end

		local function create_dir_table(a)
			local items = {}

			for _, dir in ipairs(a) do
				local subdirs = get_dirs(dir)

				for _, sub in ipairs(subdirs) do
					items[#items + 1] = {
						id = sub,
						title = sub,
						subtitle = sub,
						icon = "folder",
					}
				end
			end
			return items
		end

		local dir, why = rex.ui.pick({
			title = "Open Directory",
			placeholder = "Directory name ...",
			items = create_dir_table(DIRS),
		})
		if dir == nil then
			return
		end

		rex.call("session.create", {
			label = "testing",
			cwd = dir,
		})
		-- TODO:
		-- Normalise the directory path to create a label for the session (lowercase and grab only the last part)
		-- Find the session_id for the newly created session
		-- Create a window in the correct folder
		-- Switch to the new session
	end,
})
