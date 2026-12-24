scoreboard players set #uid temporary 0
scoreboard players set @a uid -1

execute as @r[scores={uid=-1}] run function te:game/player/uid_loop