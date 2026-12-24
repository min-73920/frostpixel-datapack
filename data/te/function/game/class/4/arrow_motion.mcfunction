execute store result score #mx temporary run data get entity @s Motion[0] 1000
execute store result score #my temporary run data get entity @s Motion[1] 1000
execute store result score #mz temporary run data get entity @s Motion[2] 1000

scoreboard players operation #speed temporary = #mx temporary
scoreboard players operation #speed temporary *= #speed temporary
scoreboard players operation #speed temporary += #my temporary
scoreboard players operation #speed temporary += #mz temporary

execute at @s run summon block_display ^ ^ ^1 {Tags:["get_pos","killat0"]}
execute store result score #fx temporary run data get entity @e[tag=get_pos,limit=1] Pos[0] 1000
execute store result score #fy temporary run data get entity @e[tag=get_pos,limit=1] Pos[1] 1000
execute store result score #fz temporary run data get entity @e[tag=get_pos,limit=1] Pos[2] 1000

execute store result score #px temporary run data get entity @s Pos[0] 1000
execute store result score #py temporary run data get entity @s Pos[1] 1000
execute store result score #pz temporary run data get entity @s Pos[2] 1000

scoreboard players operation #fx temporary -= #px temporary
scoreboard players operation #fy temporary -= #py temporary
scoreboard players operation #fz temporary -= #pz temporary


kill @e[tag=get_pos]


scoreboard players set #scale temporary 1000
scoreboard players operation #fx temporary *= #scale temporary
scoreboard players operation #fy temporary *= #scale temporary
scoreboard players operation #fz temporary *= #scale temporary


data remove storage arrow: arrow
# 2.5倍？
execute store result storage arrow: arrow.m0 double 0.0000025 run scoreboard players get #fx temporary
execute store result storage arrow: arrow.m1 double 0.0000025 run scoreboard players get #fy temporary
execute store result storage arrow: arrow.m2 double 0.0000025 run scoreboard players get #fz temporary

function te:game/class/4/arrow_motion2 with storage arrow: arrow
