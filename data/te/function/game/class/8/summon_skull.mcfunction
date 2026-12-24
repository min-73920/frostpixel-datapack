tag @e remove new
execute at @s anchored eyes positioned ^ ^ ^0.01 run summon wither_skull ~ ~ ~ {Tags:[dread_skull,killat0,new],dangerous:1b}
execute as @e[tag=new] run scoreboard players set @s portalcooldown 50
data modify entity @n[tag=new] Rotation set from entity @s Rotation 
data modify entity @n[tag=new] Owner set from entity @s UUID

execute store result score #yaw temporary run data get entity @s Rotation[0] 100
execute store result score #pitch temporary run data get entity @s Rotation[1] 100

execute store result score #random1 temporary run random value -500..500
execute store result score #random2 temporary run random value -500..500

scoreboard players operation #yaw temporary += #random1 temporary
scoreboard players operation #pitch temporary += #random2 temporary

execute store result score @n[tag=new] dread_yaw run scoreboard players get #yaw temporary
execute store result score @n[tag=new] dread_pitch run scoreboard players get #pitch temporary

execute as @e[tag=new] run rotate @s ~-180 ~

tag @e remove new

