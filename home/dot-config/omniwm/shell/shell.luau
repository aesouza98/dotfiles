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
                "control-center",
                "omniwm",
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
            },
        },
    },
    weather = {
        city = "Curitiba, PR",
        refresh = 15,
        units = "celsius",
    },
}
