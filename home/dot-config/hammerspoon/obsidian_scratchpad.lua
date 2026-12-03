-- obsidian scratchpad (vault chisano-work)
local BUNDLE = "md.obsidian"
local VAULT = "chisano-work"
local HOTKEY = { { "alt", "shift" }, "n" }
local AEROSPACE = "/opt/homebrew/bin/aerospace"

-- disable window animations
hs.window.animationDuration = 0

-- run aerospace command
local function aero(args)
    local out = hs.execute(AEROSPACE .. " " .. args)
    return (out or ""):gsub("%s+$", "")
end

-- open vault via uri
local function openVault()
    hs.execute("/usr/bin/open 'obsidian://open?vault=" .. VAULT .. "'")
end

-- find vault window by title
local function vaultWindow(app)
    if not app then return nil end
    local tag = " - " .. VAULT .. " - Obsidian"
    for _, win in ipairs(app:allWindows()) do
        if (win:title() or ""):find(tag, 1, true) then
            return win
        end
    end
    return nil
end

-- place window centered
local function place(win, screen)
    local f = screen:frame()
    win:setFrame({
        x = f.x + f.w * 0.2,
        y = f.y + f.h * 0.15,
        w = f.w * 0.6,
        h = f.h * 0.7,
    })
end

-- bring window to focused workspace
local function show(win)
    local workspace = aero("list-workspaces --focused")
    local screen = hs.screen.mainScreen()
    if win:isMinimized() then win:unminimize() end
    if workspace ~= "" then
        aero(string.format("move-node-to-workspace --window-id %d %s", win:id(), workspace))
    end
    place(win, screen)
    win:focus()
end

-- toggle show/hide
hs.hotkey.bind(HOTKEY[1], HOTKEY[2], function()
    local app = hs.application.get(BUNDLE)

    -- launch if closed
    if not app then
        openVault()
        return
    end

    if app:isHidden() then app:unhide() end
    local win = vaultWindow(app)

    -- hide if focused
    local focused = hs.window.focusedWindow()
    if win and focused and focused:id() == win:id() then
        win:minimize()
        return
    end

    -- show if open
    if win then
        show(win)
        return
    end

    -- open vault, then show
    openVault()
    local deadline = hs.timer.secondsSinceEpoch() + 5
    hs.timer.waitUntil(
        function() return vaultWindow(app) ~= nil or hs.timer.secondsSinceEpoch() > deadline end,
        function()
            local w = vaultWindow(app)
            if w then show(w) end
        end,
        0.1
    )
end)
