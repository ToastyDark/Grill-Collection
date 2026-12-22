# Remove Lobby Wand
clear @a[tag=lobby_creating] *[minecraft:custom_data~{lobby_wand:true}]

# Reset Timeout Timer
scoreboard players reset $lobby_create_timer value

# Clear Creating Tag from player
tag @a remove lobby_creating

# Remove Session Data
data remove storage lobby:create session