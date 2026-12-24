execute if score @s compass_target_team matches 0 run data modify storage temp: temp.team set value red
execute if score @s compass_target_team matches 1 run data modify storage temp: temp.team set value blue
execute if score @s compass_target_team matches 2 run data modify storage temp: temp.team set value green
execute if score @s compass_target_team matches 3 run data modify storage temp: temp.team set value yellow

#execute at @s run summon block_display ~ ~ ~ {Tags:["killat0",compass]}
function te:compass/search_player2 with storage temp: temp
#kill @e[tag=compass]