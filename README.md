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
