# Stop loop if queue is empty
execute unless data storage lobby:temp queue[0] run return fail

# Stop if current lobby doesn't have all data set

# Process lobby - Run enter, exit, and inside tick commands
function lobby:zone/process with storage lobby:temp queue[0]

# Move process queue up by removing the first element in array
data remove storage lobby:temp queue[0]
function lobby:zone/next