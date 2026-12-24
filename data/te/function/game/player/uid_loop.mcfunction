scoreboard players add #uid temporary 1
scoreboard players operation @s uid = #uid temporary
execute as @r[scores={uid=-1}] run function te:game/player/uid_loop
