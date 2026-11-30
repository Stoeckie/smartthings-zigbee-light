# Stoeckie Zigbee Light

SmartThings Edge driver for plain dimmable Zigbee bulbs that the stock Zigbee Switch driver only knows as a generic dimmer.

The stock driver gives such a bulb the profile `switch-level` with the category Switch. SmartThings only offers the fade effect in routines for a dimmer with the category Light. This driver does nothing special: on, off and level through the standard Zigbee clusters, with a Light profile.

## Use

1. Install the driver on the hub.
2. Open the bulb in the app, choose Driver, Select different driver, and pick Stoeckie Zigbee Light.

The driver writes the manufacturer and model of each bulb to the hub log, so a bulb can get its own fingerprint.

## Fingerprints

| Manufacturer | Model |
|---|---|
| Trust International B.V. | AD-DimmableLight3001 (not confirmed yet) |
| Trust International B.V. | ZLL-DimmableLigh (not confirmed yet) |

A temporary generic fingerprint (on/off and level clusters) lets the owner pick the driver for a bulb whose model name is not known yet. It will be removed.
