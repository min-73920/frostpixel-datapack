
scoreboard players operation #weakness_fix temporary = @s weakness_detect
execute unless score @s weakness_detect matches -100 run scoreboard players add #weakness_fix temporary 1
scoreboard players operation #weakness_fix temporary *= #350 temporary


execute if score @s weakness_detect matches -100 run scoreboard players set #weakness_fix temporary 0
attribute @s minecraft:attack_damage modifier remove 00000000-0000-0000-0000-000000000020
execute if score @s weakness_detect matches -100 run return 0

execute store result storage weakness: weakness.amount double 0.01 run scoreboard players get #weakness_fix temporary
function te:settings/weakness/set with storage weakness: weakness
