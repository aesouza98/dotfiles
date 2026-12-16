local wm = omniwm

-- workspace to other monitor
wm.keymap.set("Option+Shift+Tab", function(ctx: ConfigContext)
    local monitors, workspaces = ctx.monitors, ctx.workspaces
    if not monitors or #monitors ~= 2 or not workspaces then return end
    local first, second = monitors[1], monitors[2]
    local sideBySide = not first.frame or not second.frame or first.frame.x + first.frame.width <= second.frame.x
    for _, workspace in workspaces do
        if workspace.name == ctx.workspace then
            local onFirst = workspace.monitor == first.id
            local direction = if sideBySide then (if onFirst then "right" else "left") else (if onFirst then "down" else "up")
            wm.dispatch("workspace", "move-to-monitor", { id = workspace.id }, direction, { force = true })
            return
        end
    end
end, { reads = { "workspaces", "monitors", "frames" } })

-- window out of stack
wm.keymap.set("Control+Option+G", wm.cmd.move("right"))

-- hide revealed scratchpad
local function hidePad(ctx: ConfigContext)
    local bar, windows = ctx.workspaceBar, ctx.windows
    if not bar or not windows then return end
    for _, display in bar.displays do
        for _, pad in display.scratchpads do
            if not pad.visible then continue end
            local toggle = wm.cmd.scratchpad("toggle", pad.index)
            wm.dispatch(toggle)
            for _, window in windows do
                if window.id == ctx.windowId and window.scratchpadSlot == pad.index then return end
            end
            wm.dispatch(toggle)
            return
        end
    end
end

-- workspace switch, scratchpad hidden first
local padReads = { reads = { "windows", "workspaceBar", "details" } }
local back = wm.cmd.switchWorkspace("back-and-forth")
for n = 1, 10 do
    local switch = wm.cmd.switchWorkspace(n)
    wm.keymap.set("Option+" .. tostring(n % 10), function(ctx: ConfigContext)
        hidePad(ctx)
        wm.dispatch(if ctx.workspace == tostring(n) then back else switch)
    end, padReads)
end
wm.keymap.set("Option+Tab", function(ctx: ConfigContext)
    hidePad(ctx)
    wm.dispatch(back)
end, padReads)
