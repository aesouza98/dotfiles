-- Define a menu bar item
local caffeine = hs.menubar.new()

-- Function to update the display based on state
local function updateCaffeine(state)
    if state then
        caffeine:setTitle("☕")
        -- Prevent display, system, and hard disk sleep
        hs.caffeinate.set("displayIdle", true, true)
    else
        caffeine:setTitle("💤")
        hs.caffeinate.set("displayIdle", false, true)
    end
end

-- Toggle function
local function toggleCaffeine()
    updateCaffeine(not hs.caffeinate.get("displayIdle"))
end

-- Set the click callback and initial state
if caffeine then
    caffeine:setClickCallback(toggleCaffeine)
    updateCaffeine(hs.caffeinate.get("displayIdle"))
end
