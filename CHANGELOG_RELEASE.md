# Release 1.13.1+26.4

## Updated
- Updated Hardcore Revive+ for Minecraft 26.4.
- Updated the Data Pack format to 129.
- Updated build dependencies and mod metadata for Minecraft 26.4.

## Fixed
- Fixed ghosts sometimes spawning at the Vanilla Spawn instead of their Death Location when the death chunk was unloaded.
- Fixed Auto Revive timers not being properly cleared after a Soul Charm revival.
- Fixed Auto Revive timer cleanup when players reconnect after Auto Revive was disabled.
- Fixed potential removal of pre-existing forced chunks during cleanup.

## Changed
- Improved chunk loading for Ghost Spawn and Auto Revive at the Death Location.
- Added forced chunk ownership tracking to protect pre-existing forced chunks.
- Improved forced chunk cleanup when multiple players or the configured Server Spawn share the same chunk.
- Improved forced chunk cleanup during uninstall.
- Added migration support for existing Server Spawn markers from older versions.

## Notes
- Existing worlds are supported. Please create a backup before updating.
- Migration of legacy Server Spawn markers has not yet been tested in an existing world.
- English texts and translations are sometimes made or corrected with AI, so my changes and descriptions are easier to understand in English.