# Stop if player is not creating a lobby
execute unless entity @s[tag=lobby_creating] run return run function lobby:add/notif/not_creating_lobby

# Keep the id, delete other data
data modify storage lobby:temp id set from storage lobby:create session.id
data modify storage lobby:create session set value {}
data modify storage lobby:create session.id set from storage lobby:temp id

# Reset timeout timer
scoreboard players set $lobby_create_timer value 1200

# Notif
tellraw @s {text:"Corners cleared. Right click at the first corner.",color:"gold"}


