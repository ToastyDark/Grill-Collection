# Lobby Name
tellraw @s [{text:"Lobby '",color:"aqua"},{storage:"lobby:create",nbt:"session.id",bold:true,color:"white"}]
# Dimension
tellraw @s [{text:"Dimension: '",color:"aqua"},{storage:"lobby:create",nbt:"session.id"},{storage:"lobby:create",nbt:"session.dimension",color:"white",bold:true}]
#Corners
tellraw @s [{text:"Corner 1: '",color:"aqua"},{storage:"lobby:create",nbt:"session.x1"}," ",{storage:"lobby:create",nbt:"session.y1"}," ",{storage:"lobby:create",nbt:"session.z1"}]
tellraw @s [{text:"Corner 2: '",color:"aqua"},{storage:"lobby:create",nbt:"session.x2"}," ",{storage:"lobby:create",nbt:"session.y2"}," ",{storage:"lobby:create",nbt:"session.z2"}]
# Confirm Actions
tellraw @s ["",{text:"[Confirm]",color:"green",bold:true,click_event:{action:"run_command",command:"/function lobby:add/final/confirm"},hover_event:{action:"show_text",value:"Save this lobby"}},"  ",{text:"[Redo]",color:"gold",bold:true,click_event:{action:"run_command",command:"/function lobby:add/final/redo"},hover_event:{action:"show_text",value:"Clear both corners"}},"  ",{text:"[Cancel]",color:"red",bold:true,click_event:{action:"run_command",command:"/function lobby:add/final/cancel"},hover_event:{action:"show_text",value:"Stop creating this lobby"}}]