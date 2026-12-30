---@diagnostic disable: undefined-global

rex.action({
	name = "repo_travel",
	title = "Repo Travel",
	run = function(ctx, args)
		local p, err = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
		local cwd = p and p.foreground and p.foreground.cwd
		if not cwd then
			error(err or "Couldn't get the directory.")
		end

		local r, exec_err = rex.exec({ "/bin/zsh", "-lc", "gh repo view --web" }, { cwd = cwd })
		if not r then
			error(exec_err)
		end
		if not r.ok then
			error(r.stderr)
		end
	end,
})
