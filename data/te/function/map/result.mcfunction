scoreboard players set #alive temporary 0

execute if score #r_count temporary matches 1.. run scoreboard players add #alive temporary 1
execute if score #b_count temporary matches 1.. run scoreboard players add #alive temporary 1
execute if score #g_count temporary matches 1.. run scoreboard players add #alive temporary 1
execute if score #y_count temporary matches 1.. run scoreboard players add #alive temporary 1

execute if score #alive temporary matches 1 if score #r_count temporary matches 1.. run function te:map/result2 {win:red}
execute if score #alive temporary matches 1 if score #b_count temporary matches 1.. run function te:map/result2 {win:blue}
execute if score #alive temporary matches 1 if score #g_count temporary matches 1.. run function te:map/result2 {win:green}
execute if score #alive temporary matches 1 if score #y_count temporary matches 1.. run function te:map/result2 {win:yellow}

#execute if score #alive temporary matches 1 run return 0

scoreboard players set #max_dmg temporary 0

execute if score #r_count temporary matches 1.. run scoreboard players operation #max_dmg temporary > #red_dmg temporary
execute if score #b_count temporary matches 1.. run scoreboard players operation #max_dmg temporary > #blue_dmg temporary
execute if score #g_count temporary matches 1.. run scoreboard players operation #max_dmg temporary > #green_dmg temporary
execute if score #y_count temporary matches 1.. run scoreboard players operation #max_dmg temporary > #yellow_dmg temporary

scoreboard players set #dmg_winner_count temporary 0

execute if score #r_count temporary matches 1.. if score #red_dmg temporary = #max_dmg temporary run scoreboard players add #dmg_winner_count temporary 1
execute if score #b_count temporary matches 1.. if score #blue_dmg temporary = #max_dmg temporary run scoreboard players add #dmg_winner_count temporary 1
execute if score #g_count temporary matches 1.. if score #green_dmg temporary = #max_dmg temporary run scoreboard players add #dmg_winner_count temporary 1
execute if score #y_count temporary matches 1.. if score #yellow_dmg temporary = #max_dmg temporary run scoreboard players add #dmg_winner_count temporary 1

execute if score #dmg_winner_count temporary matches 1 if score #red_dmg temporary = #max_dmg temporary run function te:map/result2 {win:red}
execute if score #dmg_winner_count temporary matches 1 if score #blue_dmg temporary = #max_dmg temporary run function te:map/result2 {win:blue}
execute if score #dmg_winner_count temporary matches 1 if score #green_dmg temporary = #max_dmg temporary run function te:map/result2 {win:green}
execute if score #dmg_winner_count temporary matches 1 if score #yellow_dmg temporary = #max_dmg temporary run function te:map/result2 {win:yellow}

execute if score #dmg_winner_count temporary matches 2.. run function te:map/result3_draw

data modify storage temp: temp.r_dmg set value 0
data modify storage temp: temp.y_dmg set value 0
data modify storage temp: temp.b_dmg set value 0
data modify storage temp: temp.g_dmg set value 0


execute store result storage temp: temp.r_dmg double 0.01 run scoreboard players get #red_dmg temporary
execute store result storage temp: temp.b_dmg double 0.01 run scoreboard players get #blue_dmg temporary
execute store result storage temp: temp.g_dmg double 0.01 run scoreboard players get #green_dmg temporary
execute store result storage temp: temp.y_dmg double 0.01 run scoreboard players get #yellow_dmg temporary

tellraw @a [  {    "text": "\n━━━━━━━━━━━ ダメージ結果 ━━━━━━━━━━━\n",    "color": "light_purple",    "bold": true  },  {    "text": "RED    ",    "color": "red",    "bold": true  },  {    "text": ": ",    "color": "gray"  },  {"color":"red","nbt":"temp.r_dmg","storage":"temp:"},  {    "text": "\n",    "color": "white"  },  {    "text": "BLUE   ",    "color": "blue",    "bold": true  },  {    "text": ": ",    "color": "gray"  },  {"color":"blue","nbt":"temp.b_dmg","storage":"temp:"},  {    "text": "\n",    "color": "white"  },  {    "text": "GREEN  ",    "color": "green",    "bold": true  },  {    "text": ": ",    "color": "gray"  },  {"color":"green","nbt":"temp.g_dmg","storage":"temp:"},  {    "text": "\n",    "color": "white"  },  {    "text": "YELLOW ",    "color": "yellow",    "bold": true  },  {    "text": ": ",    "color": "gray"  },  {"color":"yellow","nbt":"temp.y_dmg","storage":"temp:"},  {    "text": "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n",    "color": "light_purple",    "bold": true  }]


gamerule keep_inventory true
