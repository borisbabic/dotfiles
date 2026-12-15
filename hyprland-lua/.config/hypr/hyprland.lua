-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")
--
--
-- https://vinitlee.github.io/hl-docs/reference/hl/HL.API.html

UTIL = require("util")
HS = require("hyprsplit")
require("keybinds")
require("monitors")
require("looks")
require("dms")
-- UTIL.notify(os.getenv("AQ_DRM_DEVICES"))
require("autostart")

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function ()
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
--

hl.env("QT_QPA_PLATFORMTHEME", "hyprqt6engine")
hl.env("QT_STYLE_OVERRIDE", "Union")

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Put it on legion integrated
-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")
--
-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({
	name = "no-gaps-wtv1",
	match = { float = false, workspace = "w[tv1]" },
	border_size = 0,
	rounding = 0,
})
hl.window_rule({
	name = "no-gaps-f1",
	match = { float = false, workspace = "f[1]" },
	border_size = 0,
	rounding = 0,
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		mfact = 0.67,
		new_status = "slave",
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	cursor = {
		no_hardware_cursors = true,
	},
	misc = {
		focus_on_activate = false,
		force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
	},
	xwayland = {
		force_zero_scaling = true,
	},
	render = {
		-- direct_scanout = 2,
		cm_auto_hdr = 1,
	},
})
hl.env("GDK_SCALE", "2")

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "floating windows",
	match = { title = "^(Picture.in.[Pp]icture)$" },
	pin = true,
	no_follow_mouse = true,
	focus_on_activate = false,
	float = true,
})

hl.window_rule({
	match = {
		title = "^(HearthstoneOverlay)$",
	},
	float = true,
	pin = true,
	no_focus = true,
	focus_on_activate = false,
	opacity = 0.5,
	no_follow_mouse = true,
	force_rgbx = false,
	no_shadow = true,
	no_dim = true,
	no_anim = true,
	no_blur = true,
	no_vrr = true,
	xray = true,
	no_initial_focus = true,
})
hl.window_rule({
	match = {
		title = "^(Battle.net.*)$",
	},
	no_follow_mouse = true,
	focus_on_activate = false,
})

hl.window_rule({
	match = {
		title = "^(Hearthstone Deck Tracker)$",
	},
	focus_on_activate = false,
	no_follow_mouse = true,
})

hl.window_rule({
	match = {
		title = "^(ToastWindow)$",
	},
	focus_on_activate = false,
	no_follow_mouse = true,
})

hl.window_rule({
	match = {
		class = "^(com.stremio.Stremio)$",
	},
	fullscreen_state = "0 2",
})

hl.window_rule({
	match = {
		class = "^(firestone standalone.exe)$",
		title = "^(Battlegrounds)$",
	},
	float = 0,
})

hl.window_rule({
	match = {
		class = "^(firestone standalone.exe)",
		-- class = "^(firestone standalone.exe)$",
		-- title = "^(Battlegrounds)$",
	},
	float = "0",
})

hl.window_rule({
	match = {
		class = "^(hearthstone.exe)$",
	},
	render_unfocused = true,
})

hl.window_rule({
	match = {
		class = "brave-browser",
	},
	no_screen_share = true,
})

hl.window_rule({
	name = "games-immediate",
	match = { class = "^(steam_app_.*|gamescope|.*\\.exe)$" },
	immediate = true, -- optional: allow tearing for lower latency
})
hl.window_rule({
	name = "chatterino-game-card-activate",
	match = {
		class = "com.chatterino.chatterino",
		title = ".*Usercard.*",
	},
	maximize = true,
	focus_on_activate = true,
})

-- DMS Include Configs
require("dms.binds")
require("dms.binds-user")
