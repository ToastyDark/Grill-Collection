# Stop if player is not creating a lobby
execute unless entity @s[tag=lobby_creating] run return run function lobby:add/notif/not_creating_lobby

# Stop if missing a corner
execute unless data storage lobby:create session.x2 run return run tellraw @s {text:"Set both corners first.",color:"red"}

# Mark Lobby as ready
data modify storage lobby:create session.ready set value true

# Save lobby to official registry
data modify storage lobby:registry lobbies append from storage lobby:create session

# Notif
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.2
tellraw @s [{text:"Lobby '",color:"green"},{storage:"lobby:create",nbt:"session.id"},"' saved. \nMake sure lobby:lobbies/",{storage:"lobby:create",nbt:"session.id"},"/ has enter, exit and tick."]

# Reset session
function lobby:add/reset



tellraw @s [{storage:"lobby:create",nbt:"session.id",bold:true},{text:" Lobby saved.",color:"green",bold:true},{text:"\nYou can now create ",bold:false,color:green}, {text:"enter",underlined:true,color:green}," ",{text:"exit",underlined:true,color:green}, {text:" and ",color:green,bold:false},{text: "tick",underlined:true,color:green},{text:" functions within ",color:"green",bold:false},{text:"'lobby:lobbies/",color:"dark_green"},{storage:"lobby:create",nbt:"session.id",color:dark_green},{text:"' for your lobby.",color:"green",bold:false}]