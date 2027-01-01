-- ==============================================================================
-- USER CONFIGURATION: environment_variables.lua
-- ==============================================================================
-- Add your custom environment variables here.
-- These will override or add to the defaults found in:
--   ~/.config/hypr/source/environment_variables.lua
--
-- NOTE: Environment variables are set directly in this file, which is
-- sourced before Hyprland starts and applies to the full session.
-- Do NOT statically override CLIPHIST_DB_PATH here; it is managed dynamically
-- by the clipboard persistence switcher (~/.config/dusky/settings/cliphist_db_env).
--
-- Syntax:
--   hl.env("XCURSOR_SIZE",    "24")
--   hl.env("HYPRCURSOR_SIZE", "24")
--
-- See: https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
-- ==============================================================================
hl.env("XCURSOR_SIZE", "20")
hl.env("HYPRCURSOR_SIZE", "20")
hl.env("XCURSOR_THEME", "Dusky-A")
hl.env("HYPRCURSOR_THEME", "Dusky-A")

-- XWayland application defaults
hl.env("GDK_BACKEND", "x11,wayland")
hl.env("QT_QPA_PLATFORM", "xcb;wayland")
hl.env("SDL_VIDEODRIVER", "x11")
hl.env("SDL_VIDEO_DRIVER", "x11")
hl.env("CLUTTER_BACKEND", "x11")
hl.env("MOZ_ENABLE_WAYLAND", "0")
