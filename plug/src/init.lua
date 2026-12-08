-- Stoeckie Zigbee Plug: an Innr Zigbee plug (relay with power metering), plus a pulse timed by the hub.
--
-- Why (8-12-2026): an LED string on a plug sometimes comes on in another mode. Stepping its controller to the next
-- mode by switching the power off and on quickly cannot be done reliably from the cloud: each command arrives with
-- a few hundred ms of jitter. Push (capability momentary) makes the hub itself switch off, wait the set time
-- (setting "Pulse: off time", default 500 ms) and switch on again, so the off time is the same every time.
-- On/off, power and energy use the standard Zigbee clusters and handlers.
local capabilities = require "st.capabilities"
local ZigbeeDriver = require "st.zigbee"
local defaults = require "st.zigbee.defaults"
local zcl_clusters = require "st.zigbee.zcl.clusters"
local log = require "log"
local zb_const = require "st.zigbee.constants"

local BUILD = "2026-12-08c"
local OnOff = zcl_clusters.OnOff

local function who(device)
  local ok, text = pcall(function()
    return string.format("manufacturer %q model %q", tostring(device:get_manufacturer()), tostring(device:get_model()))
  end)
  log.info("[zplug] " .. tostring(device.label) .. ": " .. (ok and text or "manufacturer and model unknown"))
end

local function num(v, default, lo, hi)
  local n = math.floor(tonumber(v) or default)
  if n < lo then n = lo elseif n > hi then n = hi end
  return n
end

local function pulse(_, device)
  local prefs = device.preferences or {}
  local off_s = num(prefs.pulseOffMs, 500, 50, 5000) / 1000
  local gap_s = num(prefs.pulseGapMs, 500, 50, 5000) / 1000
  local count = num(prefs.pulseCount, 1, 1, 9)
  if device:get_field("pulsing") then
    log.info("[zplug] " .. tostring(device.label) .. ": pulse already running, Push ignored")
    return
  end
  device:set_field("pulsing", true)
  log.info(string.format("[zplug] %s: pulse %d time(s), off %.2f s", tostring(device.label), count, off_s))
  local function step(i)
    device:send(OnOff.server.commands.Off(device))
    device.thread:call_with_delay(off_s, function()
      device:send(OnOff.server.commands.On(device))
      if i < count then
        device.thread:call_with_delay(gap_s, function() step(i + 1) end)
      else
        device:set_field("pulsing", nil)
        device:emit_event(capabilities.switch.switch.on())
      end
    end)
  end
  step(1)
end

-- Innr reports energy in Wh without a divisor the defaults can use: 4.09 kWh showed as 4090 kWh (8-12-2026)
local function scale(device)
  device:set_field(zb_const.SIMPLE_METERING_DIVISOR_KEY, 1000, { persist = true })
end

local function init(_, device)
  who(device)
  scale(device)
end

local function fresh(_, device)
  who(device)
  scale(device)
  pcall(function() device:configure() end)
  pcall(function() device:refresh() end)
end

local template = {
  supported_capabilities = { capabilities.switch, capabilities.powerMeter, capabilities.energyMeter, capabilities.refresh },
  lifecycle_handlers = { init = init, added = fresh, driverSwitched = fresh, doConfigure = fresh },
  capability_handlers = {
    [capabilities.momentary.ID] = { [capabilities.momentary.commands.push.NAME] = pulse },
  },
}
defaults.register_for_default_handlers(template, template.supported_capabilities)

log.info("[zplug] Stoeckie Zigbee Plug driver starting, build " .. BUILD)
ZigbeeDriver("stoeckie-zigbee-plug", template):run()
