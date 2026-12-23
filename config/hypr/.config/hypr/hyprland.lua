-- Config

local state = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
pcall(require, state .. "/theme/current/hyprland")
require("conf.env")
require("conf.execs")
require("conf.decoration")
require("conf.animations")
require("conf.input")
require("conf.general")
require("conf.keybinds")

-- Per machine: conf/hosts/<hostname>.lua
local hostname_file = io.open("/etc/hostname")
local hostname = hostname_file and hostname_file:read("l") or ""
if hostname_file then
	hostname_file:close()
end
local config_home = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
local host_file = io.open(config_home .. "/hypr/conf/hosts/" .. hostname .. ".lua")
if host_file then
	host_file:close()
	require("conf.hosts." .. hostname)
end

-- Ref https://wiki.hypr.land/Configuring/Variables/#misc
-- DISABLE random wallpaper (not sure why these aren't defaults)
hl.config({
	misc = {
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		allow_session_lock_restore = true, -- Lets a restarted Quickshell take back the lock if it crashed while locked
		session_lock_xray = true, -- Shows the desktop under the Quickshell lock until its screenshot is ready, so locking doesn't flash
	},
})

-- # Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- f[-1], f[0], f[1], f[2] - fullscreen state of the workspace. -1: no fullscreen, 0: fullscreen, 1: maximized, 2, fullscreen without fullscreen state sent to the window.

-- # "Smart gaps" / "No gaps when only"
hl.workspace_rule({
	workspace = "f[1]",
	gaps_out = 0,
	gaps_in = 0,
})
hl.window_rule({
	name = "no-gaps-f1",
	match = {
		float = false,
		workspace = "f[1]",
	},
	border_size = 0,
	rounding = 0,
})

-- ##############################
-- ### WINDOWS AND WORKSPACES ###
-- ##############################

--  See https://wiki.hypr.land/Configuring/Basics/Window-Rules/ for more
--  See https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/ for workspace rules

-- Example windowrules that are useful

-- Ignore maximize requests from all apps. You'll probably like this.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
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

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = {
		class = "hyprland-run",
	},
	move = "20 monitor_h-120",
	float = true,
})

-- Float and center nwg-look
hl.window_rule({
	match = {
		class = "nwg-look",
	},
	float = true,
	size = { "monitor_w*0.4", "monitor_h*0.6" },
	center = true,
})

-- # Pavu-control
hl.window_rule({
	match = {
		class = "org\\.pulseaudio\\.pavucontrol|yad-icon-browser",
	},
	float = true,
	size = { "monitor_w*0.4", "monitor_h*0.6" },
	center = true,
})

--  nmtui
hl.window_rule({
	match = {
		class = "nmtui",
	},
	float = true,
	size = { "monitor_w*0.4", "monitor_h*0.6" },
	center = true,
})

--  bluetui
hl.window_rule({
	match = {
		class = "bluetui",
	},
	float = true,
	size = { "monitor_w*0.4", "monitor_h*0.6" },
	center = true,
})

-- # Discord clients and whastspp
hl.window_rule({
	match = {
		class = "discord|equibop|vesktop|whatsapp",
	},
	workspace = "special:communication",
})

-- Satty (screenshot editor)
hl.window_rule({
	match = {
		class = "^(com.gabm.satty)$",
	},
	float = true,
	center = true,
})

-- WARN: Why do we have this here? revisit
-- Opacity for windows
hl.window_rule({
	match = {
		fullscreen = false,
	},
	opacity = "0.9 override 0.85 override",
})

-- Brave-browser
hl.window_rule({
	match = {
		class = "^(brave-browser)$",
	},
	opacity = "0.90 override 0.90 override 1",
})

-- Quickshell panels
hl.layer_rule({
	name = "qs_blur",
	match = {
		namespace = "^qs-(notifications|notification-center|launcher|ai-usage|weather|calendar|bluetooth|battery|reminders|bar)$",
	},
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})

hl.window_rule({
	match = {
		class = "^org\\.fiddlershell$",
	},
	float = true,
	center = true,
})

hl.window_rule({
	match = {
		class = "^org\\.fiddlershell$",
		title = "^(Settings|AI subscription usage)$",
	},
	size = { "monitor_w*0.4", "monitor_h*0.6" },
})

-- Quickshell logout menu
hl.layer_rule({
	match = { namespace = "^qs-logout$" },
	blur = true,
	no_anim = true,
})

-- Quickshell launcher
hl.layer_rule({
	match = { namespace = "^qs-launcher$" },
	animation = "popin 25%",
})

local bq_file = io.open(config_home .. "/hypr/bloodquick.lua")
if bq_file then
	bq_file:close()
	require("bloodquick")
end
