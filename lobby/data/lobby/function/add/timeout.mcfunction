# Notif
execute at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5
tellraw @s {text:"Lobby creation timed out.",color:"red",bold:true}

# Reset Sessions
function lobby:add/reset