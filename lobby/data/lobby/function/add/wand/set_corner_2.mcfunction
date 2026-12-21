# Stop if dimension is not the same as before
#execute unless data storage lobby:create session.dimension

# Set Corner 2
execute store result storage lobby:create session.x2 int 1 run data get entity @s Pos[0]
execute store result storage lobby:create session.y2 int 1 run data get entity @s Pos[1]
execute store result storage lobby:create session.z2 int 1 run data get entity @s Pos[2]

# Notif
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.8

# Measure the axis (for dx, dy, dz)
function lobby:add/measure

# Show summary after setting corners
function lobby:add/summary