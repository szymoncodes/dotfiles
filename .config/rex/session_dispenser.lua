---@diagnostic disable: undefined-global

rex.action({
	name = "session_dispenser",
	title = "Open Session Dispenser",
	run = function(ctx, args)
		local HOME = os.getenv("HOME")

		local DIRS = {
			HOME .. "/Documents",
			HOME .. "/.config",
			HOME .. "/Documents/projects",
		}

		local function create_item_info(roots)
      --[[
      Given root directory paths find existing subdirectories and put them in a format readable by rex.ui.pick().
      ]]

			local items = {}

			for _, root in ipairs(roots) do
				local result = rex.exec({ "find", "-L", root, "-mindepth", "1", "-maxdepth", "1", "-type", "d" })
				local shown = root:sub(1, #HOME) == HOME and "~" .. root:sub(#HOME + 1) or root

				for path in result.stdout:gmatch("[^\n]+") do
					local title = path:match("([^/]+)$")
					items[#items + 1] = { id = path, title = title, subtitle = shown .. "/" .. title, icon = "folder" }
				end
			end
			table.sort(items, function(a, b)
				return a.title < b.title
			end)
			return items
		end

		local function get_sessions()
      --[[
      Find labels and ids for all existing sessions.
      ]]

			local session_list, err = rex.call("session.list")
			if not session_list then
				error("session.list failed: " .. tostring(err))
			end
			return session_list.sessions
		end

		local function get_session_id(label)
      --[[
      Given a label find the id of the session.
      ]]
			local session_list = get_sessions()
			for _, info in ipairs(session_list) do
				if info.label == label then
					return info.session_id
				end
			end
		end

    -- Rex UI element asking the user to pick
		local dir, why = rex.ui.pick({
			title = "Open Directory",
			placeholder = "Directory name ...",
			items = create_item_info(DIRS),
		})
		if dir == nil then
			return
		end

		local session_label = dir:match("([^/]+)$")

    -- If session exists switch to it instead
		local session_list = get_sessions()
		for _, info in ipairs(session_list) do
			if info.label == session_label then
				local id = get_session_id(session_label)
				rex.client.queue("session.select", { session_id = id })
				return
			end
		end

    -- If session doesn't exist, create it
		local reply, err = rex.call("session.create", {
			label = session_label,
			initial_windows = {
				{
					layout = rex.layout.block({
						flavor = "com.superlogical.terminal.shell",
						options = { cwd = dir },
					}),
				},
			},
		})
		if not reply then
			error("Session not created: " .. err)
		end

		local id = get_session_id(session_label)

		rex.client.queue("session.select", { session_id = id })
	end,
})
