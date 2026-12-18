# Initialize the death marker
tag @s add hcrplus_death_location

# Assign the dying player's unique ID
scoreboard players operation @s hcrplus_player_id = @a[tag=hcrplus_dying_player,limit=1] hcrplus_player_id

# Keep the death chunk loaded when required by either spawn mode
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 3 run tag @s add hcrplus_requires_forceload
execute if score hcrplus_settings hcrplus_revive_spawn_mode matches 2 if score mnc_settings mnc_autoRevive matches 1 run tag @s add hcrplus_requires_forceload

# Track whether HCR+ successfully added the forced chunk
execute if entity @s[tag=hcrplus_requires_forceload] store success entity @s data.hcrplus_forceload byte 1 run forceload add ~ ~

# Mark chunks newly forced by HCR+
execute if entity @s[nbt={data:{hcrplus_forceload:1b}}] run tag @s add hcrplus_forceload_owner