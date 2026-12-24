tag @e remove target
$execute at @s as @a[team=$(team),distance=..7] unless score @s class_id matches 12 run tag @s add target
execute unless entity @a[tag=target] run return 0
execute at @s run playsound entity.cow.ambient master @a ~ ~ ~ 1 1
execute at @s run particle cloud ~ ~ ~ 0 0 0 0.3 50
execute as @a[tag=target] run effect give @s saturation 10 10
scoreboard players set @s passive2_ct 100

execute as @a[tag=target] run scoreboard players add @s heal 400





tag @e remove target
