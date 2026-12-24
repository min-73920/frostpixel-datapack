$execute rotated $(yaw) $(pitch) run tp @s ^ ^ ^.5
$execute if entity @s[tag=!blazing] if score @a[scores={uid=$(uid)},limit=1] passive3_count matches 10.. run tag @s add blazing
#$execute at @s positioned ~0 ~0 ~0 as @e[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] unless entity @s run return 0
tag @e remove this
tag @s add this
scoreboard players set #t temporary 0
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~0.3 ~0 as @e[distance=..0.5,tag=this] run scoreboard players set #t temporary 1
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1 ~0 as @e[distance=..0.5,tag=this] run scoreboard players set #t temporary 1
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~0.5 ~0 as @e[distance=..0.5,tag=this] run scoreboard players set #t temporary 1
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1.5 ~0 as @e[distance=..0.5,tag=this] run scoreboard players set #t temporary 1


execute if score #t temporary matches 0 run tag @e remove this
execute if score #t temporary matches 0 run return 0

execute store result storage temp: temp.sound_pitch double 0.01 run scoreboard players get @s temporary

execute at @s run function te:game/class/9/damage with storage temp: temp
tag @e remove this

