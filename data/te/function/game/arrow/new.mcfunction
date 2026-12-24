#tag @s add detected
#scoreboard players set #temp temporary 0
#execute store success score #temp temporary on origin if entity @s[type=player]
#execute store result score @s arrow_owner_uid on origin if entity @s[type=player] run scoreboard players get @s uid
#data remove storage temp: temp
#execute on origin if entity @s[type=player,team=red] run data modify storage temp: temp.team set value red
#execute on origin if entity @s[type=player,team=yellow] run data modify storage temp: temp.team set value yellow
#execute on origin if entity @s[type=player,team=blue] run data modify storage temp: temp.team set value blue
#execute on origin if entity @s[type=player,team=green] run data modify storage temp: temp.team set value green

#execute if score #temp temporary matches 1 at @s run function te:game/arrow/new_owner with storage temp: temp