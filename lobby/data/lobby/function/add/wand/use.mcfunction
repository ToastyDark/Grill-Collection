# Remove Advancement after player clicks
advancement revoke @s only lobby:create/wand_use

# Stop if cooldown is up
execute if score $lobby_wand_cd value matches 1.. run return fail
scoreboard players set $lobby_wand_cd value 10

# Reset timeout after wand
scoreboard players set $lobby_create_timer value 1200

# Set Corner 1 if it doesn't exist
execute unless data storage lobby:create session.x1 run return run function lobby:add/wand/set_corner_1
# Set Corner 2 if it doesn't exist
execute unless data storage lobby:create session.x2 run return run function lobby:add/wand/set_corner_2
# Prompt Summary and Confirmation