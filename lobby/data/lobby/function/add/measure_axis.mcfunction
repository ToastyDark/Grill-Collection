# Find and store the difference between the corners

# Store the axis to work on
$execute store result score #corner1 temp run data get storage lobby:create session.$(axis)1
$execute store result score #corner2 temp run data get storage lobby:create session.$(axis)2

# Check which of the axis have the lowest value and keep that one
scoreboard players operation #low temp = #corner1 temp
scoreboard players operation #low temp < #corner2 temp

# Check which of the axis have the higher value and keep that one
scoreboard players operation #high temp = #corner1 temp
scoreboard players operation #high temp > #corner2 temp

# Store the difference between the low and high
scoreboard players operation #size temp = #high temp
scoreboard players operation #size temp -= #low temp

# Save the low value as the x,y,z coordinate of lobby (where box starts)
$execute store result storage lobby:create session.$(axis) int 1 run scoreboard players get #low temp

# Save the size difference as the dx,dy,dz coordinate (how far the box reaches)
$execute store result storage lobby:create session.d$(axis) int 1 run scoreboard players get #size temp