# Stop if player is not 
execute unless entity @s[tag=lobby_creating] run return run function lobby:add/notif/not_creating_lobby
tellraw @s {text:"Lobby creation cancelled.",color:"red",bold:true}

# Reset Session
function lobby:add/reset