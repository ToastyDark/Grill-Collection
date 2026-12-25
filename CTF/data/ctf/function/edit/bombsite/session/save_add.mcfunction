# Make sure there is a index 0
$execute unless data storage ctf:map $(map).team$(team_num).bside[0] run data modify storage ctf:map $(map).team$(team_num).bside set value ["0"]

# Append new Bombsite
$data modify storage ctf:map $(map).team$(team_num).bsite append from storage ctf:temp bombsite_editor.player.$(id)

# Confirmation Message
function ctf:edit/bombsite/session/save_msg