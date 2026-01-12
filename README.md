# Remove Fog

A lightweight FiveM resource that removes native GTA V atmospheric fog for maximum view distance.

## Features

- Removes atmospheric fog/haze from all weather types
- Increases far clip distance for better visibility
- Disables fog volume rendering
- Enables far vehicle draw distance
- No XML file streaming required - uses native FiveM functions

## Installation

1. Download or clone this repository
2. Place the `removefog` folder in your server's `resources` directory
3. Add `ensure removefog` to your `server.cfg`
4. Restart your server

## How It Works

This resource uses FiveM's native timecycle modifier system to remove fog at runtime:

- `CreateTimecycleModifier` - Creates a custom timecycle modifier
- `SetTimecycleModifierVar` - Sets fog-related variables to zero
- `SetTimecycleModifier` - Applies the modifier continuously
- `SetFogVolumeRenderDisabled` - Disables fog volume rendering (FiveM builds 3258+)
- `SetFarDrawVehicles` - Enables rendering of distant vehicles

### Timecycle Variables Modified

| Variable | Value | Description |
|----------|-------|-------------|
| `fog_start` | 10000.0 | Pushes fog start distance far away |
| `fog_density` | 0.0 | Removes fog density |
| `fog_falloff` | 0.0 | Removes fog falloff |
| `fog_base_height` | 0.0 | Removes ground fog |
| `far_clip` | 50000.0 | Increases view distance |

## Requirements

- FiveM server
- No dependencies

## Verification

Check your F8 console for:
```
[removefog] Created no-fog timecycle modifier
```

## License

MIT License - Free to use and modify.

## Credits

- Justin Murphy
