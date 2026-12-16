return {
    profiles = {
        default = {
            theme = "catppuccin",
            center = {
                "media",
                "weather",
            },
            leading = {
                "apple-menu",
                "app-menu",
                "workspaces",
            },
            trailing = {
                "notifications",
                "omniwm",
                "volume",
                "wifi",
                "battery-details",
                "control-center",
                "clock",
            },
            workspaceBar = {
                transparentBackground = false,
                showItemBackgrounds = false,
                solidBlackBackground = false,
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
            },
        },
    },
    weather = {
        city = "Curitiba, PR",
        refresh = 15,
        units = "celsius",
    },
}
