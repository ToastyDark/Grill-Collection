# Stop if player is already dead / spectating in the door
execute if score @s ctf_respawn_cd matches 0.. run return fail

# Message
tellraw @a ["",{"selector":"@s"},{"text":" was crushed by "},{"text":"The Castle Doors","bold":true,"color":"gold"}]

# Respawn Start
function ctf:player/respawn/start
