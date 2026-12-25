# Stop if no session
execute unless entity @s[tag=ctf_bombsite_pending] run return fail 

# Store dialog values and player id
$data modify storage ctf:temp bombsite_editor.apply set value {team_num:$(team_num),time_to_explode:$(time_to_explode),gives_point:$(gives_point)}
execute store result storage ctf:temp bombsite_editor.apply.id int 1 run scoreboard players get @s id

# Apply to Bombsite
function ctf:edit/bombsite/session/store_applied with storage ctf:temp bombsite_editor.apply