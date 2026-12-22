# Mark all players that are inside the zone right now
$execute in $(dimension) as @a[x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] run tag @s add lobby_inside_temp

# Check if player just entered the lobby and isn't tagged for their current lobby
$execute as @a[tag=lobby_inside_temp,tag=!lobby_in_$(id)] at @s run function lobby:lobbies/$(id)/enter
$tag @a[tag=lobby_inside_temp] add lobby_in_$(id)
team join lobby_inside @a[tag=lobby_inside_temp]

# Run commands on players every tick they're in a lobby
$execute as @a[tag=lobby_in_$(id)] at @s run function lobby:lobbies/$(id)/tick

# Check if player exited the lobby
$execute as @a[tag=lobby_in_$(id),tag=!lobby_inside_temp] at @s run function lobby:lobbies/$(id)/exit
$tag @a[tag=!lobby_inside_temp] remove lobby_in_$(id)
execute as @a[tag=!lobby_inside_temp] run team leave lobby_inside

# Remove temporary tag for next lobby
tag @a remove lobby_inside_temp