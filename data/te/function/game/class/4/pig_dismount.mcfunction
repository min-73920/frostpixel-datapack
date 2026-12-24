scoreboard players set #temp temporary 0
execute store result score #temp temporary on vehicle if entity @s[type=pig]
execute if score #temp temporary matches 0 run scoreboard players set @s hunter_pig_ct 1200
execute if score #temp temporary matches 0 run attribute @s minecraft:fall_damage_multiplier base set 1
