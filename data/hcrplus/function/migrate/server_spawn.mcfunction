# Migrate legacy server spawn markers without forceload ownership data
execute store success entity @s data.hcrplus_forceload byte 1 run forceload add ~ ~

# Only claim ownership if HCR+ successfully added the forced chunk
execute if entity @s[nbt={data:{hcrplus_forceload:1b}}] run tag @s add hcrplus_forceload_owner