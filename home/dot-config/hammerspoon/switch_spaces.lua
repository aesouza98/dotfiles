-- BACKEND: "aerospace" | "macos"
-- To revert to native macOS Spaces, change to "macos"
local BACKEND = "aerospace"

local DEBOUNCE_SEC = 0.4
local DELTA_THRESHOLD = 3
local switching = false

local function switchWorkspace(direction)
    if BACKEND == "aerospace" then
        hs.task.new("/opt/homebrew/bin/aerospace", nil, { "workspace", "--no-stdin", "--wrap-around", direction }):start()
    else
        -- macOS Spaces via ctrl+left / ctrl+right
        local key = (direction == "prev") and "left" or "right"
        hs.eventtap.event.newKeyEvent({ "ctrl" }, key, true):post()
        hs.timer.usleep(1000)
        hs.eventtap.event.newKeyEvent({ "ctrl" }, key, false):post()
    end
end

local function handleScrollWheelEvent(event)
    if not event:getFlags().alt then return false end

    if switching then return true end

    local deltaY = event:getProperty(hs.eventtap.event.properties.scrollWheelEventPointDeltaAxis1) or 0

    if deltaY > DELTA_THRESHOLD then
        switching = true
        switchWorkspace("prev")
        hs.timer.doAfter(DEBOUNCE_SEC, function() switching = false end)
    elseif deltaY < -DELTA_THRESHOLD then
        switching = true
        switchWorkspace("next")
        hs.timer.doAfter(DEBOUNCE_SEC, function() switching = false end)
    end

    return true
end

local scrollWheelTap = hs.eventtap.new({ hs.eventtap.event.types.scrollWheel }, handleScrollWheelEvent)
scrollWheelTap:start()
