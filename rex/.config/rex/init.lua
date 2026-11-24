-- Seamless ctrl+hjkl navigation between Rex panes and nvim windows, like
-- vim-tmux-navigator. When the focused pane runs vim, the key goes through to it,
-- and nvim calls `rex focus <direction>` itself once it reaches its edge window.
local terminal = "com.superlogical.terminal"
local directions = { h = "left", j = "down", k = "up", l = "right" }

local function runs_vim(block_id)
	local process = rex.block.call(terminal, "process", { block_id = block_id })
	local name = process and process.foreground and process.foreground.name or ""
	return name:match("^g?n?vim?x?$") ~= nil or name == "view" or name == "fzf"
end

for key, direction in pairs(directions) do
	rex.bind("ctrl+" .. key, function(ctx)
		if runs_vim(ctx.block_id) then
			return false
		end
		rex.session.focus_direction({ direction = direction })
		return true
	end)
end
