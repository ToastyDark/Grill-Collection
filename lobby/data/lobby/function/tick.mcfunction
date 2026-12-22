# Prepare to  gothrough each lobby and check if a player entered, exited, or is actively inside the lobby
# Store the lobby registry in temporary processing queue
data modify storage lobby:temp queue set from storage lobby:registry lobbies

# Begin loop to check/process each lobby
function lobby:zone/next

# Creation Tick
function lobby:add/tick