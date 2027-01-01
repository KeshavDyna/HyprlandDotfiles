-- ==============================================================================
-- USER CONFIGURATION: keybinds.lua
-- ==============================================================================
-- Add your custom keybinds here.
-- These will override or add to the defaults found in ~/.config/hypr/source/
-- This file can also be managed with dusky keybinds manager from the rofi
-- menu or from dusky control center.
--
-- Syntax:
--   local mainMod = "SUPER"
--   hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
--   hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"), { description = "Launch terminal" })
--
-- NOTE: 'terminal', 'browser', etc. are globals defined in default_apps.lua.
--
-- See: https://wiki.hypr.land/configuring/core/binds/
-- ==============================================================================

-- local mainMod = "SUPER"

hl.bind(
    "SUPER + Q",
    hl.dsp.exec_cmd("dusky-run " .. terminal),
    { description = "Launch Terminal", submap_universal = true  }
)

hl.bind(
    "SUPER + W",
    hl.dsp.exec_cmd("dusky-run " .. browser),
    { description = "Launch Browser", submap_universal = true  }
)

hl.bind(
    "SUPER + E",
    hl.dsp.exec_cmd("dusky-run " .. fileManager),
    { description = "File Manager", submap_universal = true  }
)

hl.bind(
    "SUPER + R",
    hl.dsp.exec_cmd("dusky-run " .. textEditor),
    { description = "Open Text Editor", submap_universal = true  }
)

-- Restore pre-Dusky workspace shortcuts
for workspace = 1, 10 do
    local key = tostring(workspace % 10)
    local switch = "SUPER + " .. key
    local move = "SUPER + SHIFT + " .. key

    hl.unbind(switch)
    hl.unbind(move)
    hl.bind(switch, hl.dsp.focus({ workspace = workspace }))
    hl.bind(move, hl.dsp.window.move({ workspace = workspace }))
end

-- Personal window keybind swap
local window_keys = {
    { letter = "h", arrow = "left",  direction = "l", x = -30, y = 0,   label = "Decrease width" },
    { letter = "j", arrow = "down",  direction = "d", x = 0,   y = 30,  label = "Increase height" },
    { letter = "k", arrow = "up",    direction = "u", x = 0,   y = -30, label = "Decrease height" },
    { letter = "l", arrow = "right", direction = "r", x = 30,  y = 0,   label = "Increase width" },
}

for _, key in ipairs(window_keys) do
    local resize = "SUPER + " .. key.letter
    local focus = "SUPER + " .. key.arrow
    local move = "SUPER + SHIFT + " .. key.arrow

    hl.unbind(resize)
    hl.unbind(focus)
    hl.unbind("SUPER + SHIFT + " .. key.letter)

    hl.bind(resize, hl.dsp.window.resize({ x = key.x, y = key.y, relative = true }),
        { description = key.label, repeating = true })
    hl.bind(focus, hl.dsp.focus({ direction = key.direction }),
        { description = "Focus " .. key.arrow, repeating = true })
    hl.bind(move, hl.dsp.window.move({ direction = key.direction }),
        { description = "Move " .. key.arrow, repeating = true })
end

hl.unbind("SUPER + N")
hl.bind("SUPER + N", hl.dsp.exec_cmd("pkill hyprsunset || hyprsunset -t 4500"),
    { description = "Toggle Night Light" })


hl.unbind("SUPER + W")
hl.unbind("SUPER + B")

hl.bind("SUPER + W", hl.dsp.exec_cmd("pkill hyprpicker || hyprpicker -a"),
    { description = "Color Picker" })

hl.bind("SUPER + B", hl.dsp.exec_cmd("dusky-run " .. browser),
    { description = "Launch Brave", submap_universal = true })

hl.unbind("SUPER + T")
hl.bind("SUPER + T", hl.dsp.exec_cmd("dusky-run " .. terminal),
    { description = "Launch Terminal", submap_universal = true })

hl.unbind("SUPER + C")
hl.unbind("SUPER + SHIFT + C")
hl.unbind("SUPER + Q")

hl.bind("SUPER + Q", hl.dsp.window.close(),
    { description = "Close Focused Window" })

hl.bind("SUPER + SHIFT + Q",
    hl.dsp.exec_cmd(dusky_scripts .. "hypr/pkill/kill_focused_process.sh"),
    { description = "Kill Focused Process" })

hl.unbind("SUPER + C")
hl.unbind("SUPER + SHIFT + C")
hl.unbind("SUPER + SHIFT + T")

hl.bind("SUPER + C",
    hl.dsp.exec_cmd("pgrep tesseract || (slurp | grim -g - - | tesseract stdin stdout -l eng | wl-copy)"),
    { description = "OCR Selected Area to Clipboard" })

hl.bind("SUPER + SHIFT + C",
    hl.dsp.exec_cmd("grim - | tesseract stdin stdout -l eng | wl-copy"),
    { description = "OCR Full Screen to Clipboard" })

hl.bind("backslash",
    hl.dsp.exec_cmd("/usr/bin/vesktop --run-shortcut toggleMute"),
    { description = "Toggle Vesktop Mic Mute" })

hl.unbind("SUPER + M")
hl.bind("SUPER + M", hl.dsp.exec_cmd("/usr/bin/blanket"),
    { description = "Open Blanket" })

hl.unbind("SUPER + SHIFT + M")
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("/usr/bin/spotify"),
    { description = "Open Spotify" })

hl.unbind("SUPER + G")
hl.bind("SUPER + G", hl.dsp.exec_cmd("claude-desktop"),
    { description = "Open Claude Desktop" })
