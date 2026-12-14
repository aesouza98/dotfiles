-- Application launcher hotkeys.
-- Window/workspace management stays in ~/.aerospace.toml; these keys are free there.

local GHOSTTY = "/Applications/Ghostty.app"
local GHOSTTY_BUNDLE_ID = "com.mitchellh.ghostty"
local CHROME = "/Applications/Google Chrome.app"
local HELIUM = "/Applications/Helium.app"
local SLACK = "/Applications/Slack.app"
local SLACK_BUNDLE_ID = "com.tinyspeck.slackmacgap"
local AEROSPACE = "/opt/homebrew/bin/aerospace"

-- hs.task objects are garbage collected if nothing references them, which kills
-- the task before it runs. Keep every running task alive until it exits.
local running = {}

local function run(binary, args, onExit)
    local task
    task = hs.task.new(binary, function(code, stdout, stderr)
        running[task] = nil
        if onExit then onExit(code, stdout, stderr) end
    end, args)
    running[task] = true
    task:start()
end

-- 'open -n' asks the app for a brand new window instead of reusing the running one.
local function openNew(app, ...)
    local args = { "-n", "-a", app }
    for _, arg in ipairs({ ... }) do
        table.insert(args, arg)
    end
    if #args > 3 then
        table.insert(args, 4, "--args")
    end
    run("/usr/bin/open", args)
end

-- Ghostty quits the extra instance spawned by 'open -n', taking its window with
-- it, so drive the running app through its AppleScript interface instead.
local function newGhosttyWindow()
    if hs.application.get(GHOSTTY_BUNDLE_ID) then
        run("/usr/bin/osascript", { "-e", 'tell application "Ghostty" to new window' })
    else
        run("/usr/bin/open", { "-a", GHOSTTY })
    end
end

-- hs.application.launchOrFocus* does not work with AeroSpace: windows of other
-- workspaces are parked off-screen, so the app activates without becoming visible.
local function focusOrLaunch(bundleID, app)
    run(AEROSPACE, { "list-windows", "--monitor", "all", "--app-bundle-id", bundleID, "--format", "%{window-id}" },
        function(_, stdout)
            local windowID = stdout and stdout:match("(%d+)")
            if windowID then
                run(AEROSPACE, { "focus", "--window-id", windowID })
            else
                run("/usr/bin/open", { "-a", app })
            end
        end)
end

-- Ghostty: new window
hs.hotkey.bind({ "alt" }, "return", newGhosttyWindow)

-- Chrome: new window
hs.hotkey.bind({ "alt", "shift" }, "return", function()
    openNew(CHROME, "--new-window")
end)

-- Helium: new window
hs.hotkey.bind({ "alt", "shift" }, "b", function()
    openNew(HELIUM, "--new-window")
end)

-- Slack: focus the existing window, or launch it
hs.hotkey.bind({ "alt", "shift" }, "s", function()
    focusOrLaunch(SLACK_BUNDLE_ID, SLACK)
end)

-- Obsidian: open vault chisano-work
hs.hotkey.bind({ "alt", "shift" }, "o", function()
    run("/usr/bin/open", { "obsidian://open?vault=chisano-work" })
end)

-- Obsidian: open vault chisano
hs.hotkey.bind({ "alt", "ctrl", "shift" }, "o", function()
    run("/usr/bin/open", { "obsidian://open?vault=chisano" })
end)
