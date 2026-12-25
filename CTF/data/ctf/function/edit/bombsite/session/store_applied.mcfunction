# Store dialog values to sessions
$data modify storage ctf:temp bombsite_editor.player.$(id).team_num set value $(team_num)
$data modify storage ctf:temp bombsite_editor.player.$(id).time_to_explode set value $(time_to_explode)
$data modify storage ctf:temp bombsite_editor.player.$(id).gives_points set value $(gives_point)

# Save
$function ctf:edit/bombsite/session/save_add with storage ctf:temp bombsite_editor.player.$(id)

# End Save
function ctf:edit/bombsite/session/save_msg