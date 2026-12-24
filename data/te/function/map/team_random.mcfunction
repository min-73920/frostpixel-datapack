team leave @a
scoreboard players set #temp temporary 0
$execute as @r[team=!blue,team=!red,team=!yellow,team=!green] run function te:map/team_random2 {max_team:$(max_team)}