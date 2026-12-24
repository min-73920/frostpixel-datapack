scoreboard players add @s passive2_count 1
execute if score @s passive2_count matches 4.. run scoreboard players set @s passive2_count 1
execute at @s run playsound minecraft:entity.arrow.hit_player master @s ~ ~ ~ 1 0

