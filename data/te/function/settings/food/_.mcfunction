# 自然再生
execute store result score #max_health temporary run attribute @s max_health base get
execute store result score #health temporary run data get entity @s Health
execute unless score #max_health temporary > #health temporary run return 0

scoreboard players set @s food_timer 80
scoreboard players add @s heal 100
# 1tickで1減る 10lvでなぜか1
scoreboard players add @s add_food 10
item modify entity @s saddle te:add_exhaustion

#effect give @s minecraft:hunger 1 39 true
