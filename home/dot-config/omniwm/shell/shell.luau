return {
    profiles = {
        default = {
            theme = "flexoki",
            center = {
                "clock",
                "weather",
            },
            leading = {
                "apple-menu",
                "app-menu",
                "workspaces",
            },
            trailing = {
                "media",
                "notifications",
                "omniwm",
                "status-item",
                "status-item@globalprotect",
                "control-center",
                "wifi",
                "bluetooth",
                "volume",
                "battery-details",
            },
            workspaceBar = {
                transparentBackground = false,
                showItemBackgrounds = false,
                solidBlackBackground = false,
                height = 30,
                fullWidth = true,
                windowLevel = "status",
            },
            widgets = {
                ["active-window"] = {
                    display = "icon_only",
                },
                workspaces = {
                    compact = true,
                    indicator = "underline",
                    occupiedBackground = true,
                    showColumnGroups = false,
                },
                ["status-item@vorssaint"] = {
                    bundleID = "com.vorssaint.utils",
                    display = "themed",
                    ordinal = 0.0,
                },
                clock = {
                    icon = true,
                },
                notifications = {
                    native = false,
                },
                volume = {
                    step = 3.0,
                },
                ["status-item"] = {
                    bundleID = "com.vorssaint.utils",
                    ordinal = 0.0,
                    clickMode = "native",
                    hideWhenInactive = true,
                },
                ["status-item@globalprotect"] = {
                    bundleID = "com.paloaltonetworks.GlobalProtect.client",
                    display = "mirror",
                    ordinal = 0.0,
                    clickMode = "native",
                    hideWhenInactive = false,
                },
            },
            priority = {
                "workspaces",
                "app-menu",
                "apple-menu",
                "clock",
                "control-center",
                "omniwm",
                "hidden-bar",
                "battery-details",
                "wifi",
                "volume",
                "notifications",
                "media",
                "bluetooth",
                "weather",
                "status-item",
                "scratchpads",
                "system-stats",
                "active-window",
            },
            hiddenBar = {
                enabled = true,
            },
        },
    },
    weather = {
        city = "Curitiba, PR",
        refresh = 15,
        units = "celsius",
    },
}
