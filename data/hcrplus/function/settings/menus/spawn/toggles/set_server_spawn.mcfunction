# Release previously forced server spawn chunks when no longer required
execute as @e[type=minecraft:marker,tag=hcrplus_server_spawn] at @s run function hcrplus:util/release_death_chunk

# Remove previous server spawn markers
kill @e[type=minecraft:marker,tag=hcrplus_server_spawn]

# Create the new server spawn marker
summon minecraft:marker ~ ~ ~ {Tags:["hcrplus_server_spawn"]}

# Track whether HCR+ successfully added the forced chunk
execute as @e[type=minecraft:marker,tag=hcrplus_server_spawn,sort=nearest,limit=1] at @s store success entity @s data.hcrplus_forceload byte 1 run forceload add ~ ~

# Mark chunks newly forced by HCR+
execute as @e[type=minecraft:marker,tag=hcrplus_server_spawn,sort=nearest,limit=1] if entity @s[nbt={data:{hcrplus_forceload:1b}}] run tag @s add hcrplus_forceload_owner

# Notify the operator and refresh the settings menu
tellraw @s {"text":"HCRPlus Server Spawn has been set to your current position.","color":"green"}
function hcrplus:settings/menus/spawn/page1