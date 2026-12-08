-- Report the browsed directory to the terminal as OSC 7, so a new terminal tab
-- or pane opened while yazi runs starts where yazi is, not where yazi started.
local function report()
	local url = "file://" .. (ya.host_name() or "") .. tostring(cx.active.current.cwd)
	io.stdout:write("\27]7;" .. url .. "\27\\")
	io.stdout:flush()
end

return {
	setup = function()
		ps.sub("cd", report)
	end,
}
