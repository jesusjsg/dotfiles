-- Monitor configuration, loaded from hyprland.lua.
--
-- List current monitors and supported resolutions with: hyprctl monitors all
-- Docs: https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@60",
  position = "1920x0",
  scale = "1",
})

hl.monitor({
  output = "HDMI-A-2",
  mode = "1920x1080@74",
  position = "0x0",
  scale = "1",
})
