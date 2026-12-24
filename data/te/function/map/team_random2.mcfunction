$scoreboard players set #max_team temporary $(max_team)
scoreboard players add #temp temporary 1
execute if score #temp temporary matches 1 run team join red
execute if score #temp temporary matches 2 run team join blue
execute if score #temp temporary matches 3 run team join green
execute if score #temp temporary matches 4 run team join yellow
execute if score #temp temporary = #max_team temporary run scoreboard players set #temp temporary 0
$execute as @r[team=!blue,team=!red,team=!yellow,team=!green] run function te:map/team_random2 {max_team:$(max_team)}
