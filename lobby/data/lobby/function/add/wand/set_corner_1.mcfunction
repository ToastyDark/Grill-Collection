# Store Position Data
execute store result storage lobby:create session.x1 int 1 run data get entity @s Pos[0]
execute store result storage lobby:create session.y1 int 1 run data get entity @s Pos[1]
execute store result storage lobby:create session.z1 int 1 run data get entity @s Pos[2]
data modify storage lobby:create session.dimension set from entity @s Dimension

# Notif
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.5
tellraw @s [{text:"Corner 1 set at ",color:"white"},{storage:"lobby:create",nbt:"session.x1",color:"aqua"}," ",{storage:"lobby:create",nbt:"session.y1",color:"aqua"}," ",{storage:"lobby:create",nbt:"session.z1",color:"aqua"},". Now right click at the opposite corner."]