# This death marker no longer requires the chunk
tag @s remove hcrplus_requires_forceload

# Only release chunks originally forced by HCR+
execute unless entity @s[tag=hcrplus_forceload_owner] run return 0

# Calculate the current chunk coordinates
execute store result score #death_x hcrplus_chunk_coord run data get entity @s Pos[0] 0.0625
execute store result score #death_z hcrplus_chunk_coord run data get entity @s Pos[2] 0.0625

# Find other death markers requiring a forced chunk in this dimension
tag @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] remove hcrplus_chunk_candidate
tag @e[type=minecraft:marker,tag=hcrplus_death_location,tag=hcrplus_requires_forceload,distance=0..] add hcrplus_chunk_candidate

# Include the configured HCR+ server spawn
tag @e[type=minecraft:marker,tag=hcrplus_server_spawn,distance=0..] add hcrplus_chunk_candidate

# Compare chunk X coordinates
execute as @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] store result score @s hcrplus_chunk_coord run data get entity @s Pos[0] 0.0625
execute as @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] unless score @s hcrplus_chunk_coord = #death_x hcrplus_chunk_coord run tag @s remove hcrplus_chunk_candidate

# Compare chunk Z coordinates
execute as @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] store result score @s hcrplus_chunk_coord run data get entity @s Pos[2] 0.0625
execute as @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] unless score @s hcrplus_chunk_coord = #death_z hcrplus_chunk_coord run tag @s remove hcrplus_chunk_candidate

# Transfer ownership if another death marker still requires this chunk
execute unless entity @e[type=minecraft:marker,tag=hcrplus_chunk_candidate,tag=hcrplus_server_spawn] run tag @e[type=minecraft:marker,tag=hcrplus_chunk_candidate,tag=hcrplus_death_location,limit=1] add hcrplus_forceload_owner

# Release the chunk only when no other marker requires it
execute unless entity @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] run forceload remove ~ ~

# Cleanup temporary tags and scores
tag @s remove hcrplus_forceload_owner
tag @e[type=minecraft:marker,tag=hcrplus_chunk_candidate] remove hcrplus_chunk_candidate
scoreboard players reset @e[type=minecraft:marker] hcrplus_chunk_coord
scoreboard players reset #death_x hcrplus_chunk_coord
scoreboard players reset #death_z hcrplus_chunk_coord