# Ghost Spawn Mode
# 0 = Server Spawn
# 1 = Nearest Living Player
# 2 = Vanilla Spawn
# 3 = Death Location

# Server Spawn
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 0 at @e[type=minecraft:marker,tag=hcrplus_server_spawn,limit=1] run tp @s ~ ~ ~

# Nearest Living Player
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 1 at @s run tp @s @a[gamemode=!spectator,scores={Lives=1..},sort=nearest,limit=1]

# Vanilla Spawn
# No teleport required.
# Minecraft keeps the player's Bed / Respawn Anchor, otherwise World Spawn.

# Death Location
tag @s add hcrplus_ghost_spawn_player
tag @e[type=minecraft:marker,tag=hcrplus_death_location] remove hcrplus_death_location_match

# Find the death marker belonging to this player
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 3 as @e[type=minecraft:marker,tag=hcrplus_death_location] if score @s hcrplus_player_id = @a[tag=hcrplus_ghost_spawn_player,limit=1] hcrplus_player_id run tag @s add hcrplus_death_location_match

# Attempt teleportation and track success
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 3 run scoreboard players set @s hcrplus_spawn_success 0
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 3 at @e[type=minecraft:marker,tag=hcrplus_death_location_match,limit=1] store success score @s hcrplus_spawn_success run tp @s ~ ~ ~

# Count failed death location teleport attempts
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 3 unless score @s hcrplus_spawn_success matches 1 run scoreboard players add @s hcrplus_spawn_attempts 1

# Mark successful or timed-out ghost spawns for cleanup
execute if score @s hcrplus_spawn_success matches 1 run tag @s add hcrplus_spawn_finished
execute if score @s hcrplus_spawn_attempts matches 100.. run tag @s add hcrplus_spawn_finished

# Release the death chunk unless Auto Revive requires it
execute if entity @s[tag=hcrplus_spawn_finished] unless score mnc_settings mnc_autoRevive matches 1 as @e[type=minecraft:marker,tag=hcrplus_death_location_match] at @s run function hcrplus:util/release_death_chunk
execute if entity @s[tag=hcrplus_spawn_finished] if score mnc_settings mnc_autoRevive matches 1 unless score hcrplus_settings hcrplus_revive_spawn_mode matches 2 as @e[type=minecraft:marker,tag=hcrplus_death_location_match] at @s run function hcrplus:util/release_death_chunk

# Cleanup temporary tags
tag @e[type=minecraft:marker,tag=hcrplus_death_location_match] remove hcrplus_death_location_match
tag @s remove hcrplus_ghost_spawn_player

# Retry incomplete death location teleports
execute if score hcrplus_settings hcrplus_ghost_spawn_mode matches 3 unless entity @s[tag=hcrplus_spawn_finished] run return 0
tag @s remove hcrplus_spawn_finished

# Finish ghost spawn
tag @s add hcrplus_ghost
tag @s remove hcrplus_pending_ghost_spawn

# Reset temporary spawn scores
scoreboard players reset @s hcrplus_spawn_success
scoreboard players reset @s hcrplus_spawn_attempts