execute if score @s passive2_ct matches 1.. run return 0

effect give @s speed 5 1 true
scoreboard players add @s attack_damage_percent 75
scoreboard players set @s passive2_ct 300
execute at @s run playsound entity.zombie.death master @a ~ ~ ~ 1 1.5
