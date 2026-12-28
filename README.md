# Soft Limit

Drive a car or motorcycle and use `/limit 80` for 80 km/h or `/limit 50 mph`. `/limit off` releases the limiter. Leaving the driver seat cancels it. The script cuts throttle at the threshold. Hills and momentum can still increase speed.

## Installation

Copy the folder as `resources/fivem-softlimit` and add `ensure fivem-softlimit` to `server.cfg`. Restart the server. No framework or database required.

## Testing

Run `lua test.lua` from this directory for mocked command checks. Verify the commands in FiveM before deploying.
