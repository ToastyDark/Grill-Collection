# Stop if No Bombsites left
execute unless entity @e[tag=ctf_bombsite,nbt={data:{team_num:1}}] run return fail

# Modify to Break TNT
item modify entity @s weapon.mainhand ctf:flag_claw/break_tnt

