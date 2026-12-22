# Stop if No Bombsites left
execute if entity @s[team=ctf_team1] unless entity @e[tag=ctf_bombsite,nbt={data:{team_num:2}}] run return fail
execute if entity @s[team=ctf_team2] unless entity @e[tag=ctf_bombsite,nbt={data:{team_num:1}}] run return fail

# Modify to Break TNT
item modify entity @s weapon.mainhand ctf:flag_claw/break_tnt

