# Usage: /function lobby:create {id:"ctf"}

# Stop if lobby already exists
$execute if data storage lobby:registry lobbies[{id:"$(id)"}] run return run tellraw @s {text:"A lobby called '$(id) already exists",color:"red"}

# Stop if someone else is creating a lobby
execute if data storage lobby:create session run return run tellraw @s {text:"Someone is already creating a lobby. Please wait.",color:"red"}


# Start Lobby creation
# Create a session for lobby creation
$data modify storage lobby:create session set value {id:"$(id)"}

# Tag player
tag @s add lobby_creating

# Start timeout timer for lobby creation (60s)
scoreboard players set $lobby_create_timer value 1200

# Define wand's click cooldown
scoreboard players set $lobby_wand_cd value 0

# Give player wand
give @s minecraft:breeze_rod[minecraft:consumable={consume_seconds:1000000,animation:"none",sound:"minecraft:intentionally_empty",has_consume_particles:false},minecraft:custom_data={lobby_wand:true},minecraft:item_name={text:"Lobby Wand",color:"dark_aqua",bold:true},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1,lore=[{"color":"gray","italic":false,"text":"Item to set lobby corners."}]]
$tellraw @s [{text:"Creating lobby for $(id): ",color:"blue",bold:true},{text:"\n- Stand at the first corner and right click the wand.",color:"white",bold:false}]