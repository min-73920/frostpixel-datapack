# skill dmg
scoreboard players set @e[tag=new] class_temporary_4 250
scoreboard players operation @s charge -= #30 temporary






execute if score @s class_temporary_0 matches 1.. run scoreboard players set @s class_temporary_0 1
execute if score @s class_temporary_0 matches 1.. if score @s class_temporary_1 matches 1.. run scoreboard players set @s class_temporary_1 1
execute if score @s class_temporary_0 matches 1.. run return 0
# @s class_temporary_0 = EPH増加バフの継続時間 tier I
scoreboard players add @s bow_eph 6
scoreboard players add @s melee_eph 6
scoreboard players set @s class_temporary_0 240
execute at @s run playsound minecraft:entity.warden.death master @a ~ ~ ~ 1 1
execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 0.75