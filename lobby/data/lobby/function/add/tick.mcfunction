# Check if lobby maker left mid session

# Countdown Timeout
scoreboard players remove $lobby_create_timer value 1
execute if score $lobby_create_timer value matches ..0 as @a[tag=lobby_creating] run function lobby:add/timeout