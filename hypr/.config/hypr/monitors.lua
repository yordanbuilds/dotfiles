-- Scale, resolution and arrangement are set from the monitor panel in the top
-- bar, as are refresh rate and rotation, and saved for each monitor in
-- ~/.local/state/omarchy/monitors/settings. This file is for what the panel
-- doesn't cover, and it loads after Omarchy's defaults. A choice made in the
-- panel still wins for that monitor, unless the panel's choices are switched
-- off below.
--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- Ignore the monitor panel's saved choices, so this file alone sets every
-- monitor, such as to keep the same setup in your dotfiles across machines.
-- The panel's changes then last only until Hyprland reloads. With the panel
-- off, match a monitor by its description rather than the port it's in:
-- hl.monitor({ output = "desc:Dell Inc. DELL U2723QE", mode = "preferred", position = "auto", scale = 1.5 })
-- omarchy_monitor_panel_settings = false

-- Scale every monitor without a choice of its own (Omarchy picks "auto").
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })

-- GTK and XWayland scale, a whole number (Omarchy sets 2 until a scale is
-- chosen in the panel, then follows the lowest monitor scale).
-- hl.env("GDK_SCALE", "1")

-- Keep a monitor off, such as the phantom output an Apple 6K XDR can show.
-- hl.monitor({ output = "DP-3", disabled = true })

-- Run a mode the panel doesn't offer: a resolution below 1080p or of another
-- shape, a fast rate at a resolution other than the current one, or a scale
-- outside its presets.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "auto", scale = 1.5 })

-- 10-bit color.
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, bitdepth = 10 })

-- Variable refresh rate (0 = off, 1 = always, 2 = fullscreen only, 3 = fullscreen games/video).
-- hl.config({ misc = { vrr = 2 } })

-- Kept from your earlier monitors.lua, which is saved as monitors.lua.bak.1796551516.
-- XWayland apps (Steam, GTK3 X11 apps) aren't scaled by Hyprland (force_zero_scaling),
-- so they scale themselves via GDK_SCALE. Integer only; 2 matches the 5K main mode.
-- Read at app launch only: restart Steam after changing.
local omarchy_monitor_scale = 1.25

-- Variable refresh rate (FreeSync) only for fullscreen apps (games), so the desktop
-- doesn't flicker. Needs "Variable Refresh Rate" on in the monitor's Gaming OSD.
hl.config({
  misc = {
    vrr = 2,
  },
})
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })
hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1.25 })

-- ASUS ROG Strix XG27JCG dual mode (RX 580 has no DSC, so 5K tops out at 60Hz):
--   normal mode            -> 5120x2880@60, scale 2
--   Frame Rate Boost (OSD) -> 2560x1440 at the highest refresh offered (240Hz), scale 1 (gaming)
-- The monitor re-plugs with a different mode list when Frame Rate Boost is toggled,
-- so pick the mode from what it currently offers.
local function xg27jcg(monitor)
  if not (monitor and monitor.description and monitor.description:find("XG27JCG", 1, true)) then return end

  local has5k, best = false, nil
  for _, m in ipairs(monitor.available_modes or {}) do
    if m.width == 5120 and m.height == 2880 then has5k = true end
    if m.width == 2560 and m.height == 1440 and (not best or m.refresh_rate > best.refresh_rate) then best = m end
  end

  if has5k then
    hl.monitor({ output = monitor.name, mode = "5120x2880@59.99", position = "auto", scale = 2 })
  elseif best then
    hl.monitor({ output = monitor.name, mode = string.format("2560x1440@%.2f", best.refresh_rate), position = "auto", scale = 1 })
  end
end

local function xg27jcg_all()
  for _, m in ipairs(hl.get_monitors() or {}) do xg27jcg(m) end
end

hl.on("hyprland.start", xg27jcg_all)
hl.on("config.reloaded", xg27jcg_all)
hl.on("monitor.added", function(monitor)
  local name = monitor and monitor.name
  hl.timer(function()
    if name then xg27jcg(hl.get_monitor(name)) end
  end, { type = "oneshot", timeout = 1 })
end)

