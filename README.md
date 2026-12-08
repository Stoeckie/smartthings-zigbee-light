# Stoeckie Zigbee Light

SmartThings Edge driver for plain dimmable Zigbee bulbs that the stock Zigbee Switch driver only knows as a generic dimmer.

The stock driver gives such a bulb the profile `switch-level` with the category Switch. SmartThings only offers the fade effect in routines for a dimmer with the category Light. This driver does nothing special: on, off and level through the standard Zigbee clusters, with a Light profile.

## Use

1. Install the driver on the hub.
2. Open the bulb in the app, choose Driver, Select different driver, and pick Stoeckie Zigbee Light.

## Fingerprints

| Manufacturer | Model | Seen on |
|---|---|---|
| Trust International B.V. | ZLL-DimmableLigh | Trust dimmable outdoor light |

Only bulbs with their own fingerprint land on this driver, so a new wall dimmer or plug still gets the stock driver. For another bulb: add its manufacturer and model (the driver writes both to the hub log).


## Stoeckie Zigbee Plug (folder `plug`, build 2026-12-08b)

For Innr Zigbee plugs with power metering (OSP 240 outdoor plug, SP 120, SP 234, SP 240, SP 242, SP 244): on/off, power, energy, and a **pulse** timed by the hub.

Why: some LED strings change mode when their power is switched off and on quickly. From the cloud the time in between varies by a few hundred milliseconds, so it hits or misses. **Push** (capability Momentary, also in routines) makes the hub switch the plug off, wait, and switch it on again, with the same off time every time.

Settings:

| Setting | Default | |
|---|---|---|
| Pulse: off time (ms) | 500 | 50 to 5000 |
| Pulse: how many times | 1 | 1 to 9 |
| Pulse: on time between pulses (ms) | 500 | only with more than 1 pulse |

Install from the Stoeckie Edge Drivers channel, then in the app: the plug, three dots, Driver, Select a different driver, Stoeckie Zigbee Plug. Routines on the plug keep working.
